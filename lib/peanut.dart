import 'package:flutter/material.dart';

import 'shared.dart';

class PeanutOilCalculatorPage extends StatefulWidget {
  const PeanutOilCalculatorPage({
    super.key,
    required this.language,
    required this.settings,
    required this.onHistoryAdd,
  });

  final AppLanguage language;
  final FormulaSettings settings;
  final ValueChanged<HistoryEntry> onHistoryAdd;

  @override
  State<PeanutOilCalculatorPage> createState() =>
      _PeanutOilCalculatorPageState();
}

class _PeanutOilCalculatorPageState extends State<PeanutOilCalculatorPage> {
  final TextEditingController _seedPriceController = TextEditingController();
  final TextEditingController _actualGoodPeanutController =
      TextEditingController();
  final TextEditingController _labOilPercentController =
      TextEditingController();
  final TextEditingController _cakeRateController = TextEditingController();
  final TextEditingController _cakeOilPercentController =
      TextEditingController();
  final TextEditingController _cakeProteinPercentController =
      TextEditingController();
  final TextEditingController _cakeFfaPercentController =
      TextEditingController();
  final TextEditingController _oilFfaPercentController =
      TextEditingController();

  PeanutOilCalculationResult? _result;
  String? _error;
  bool _showDetails = false;
  PeanutSaleMode _saleMode = PeanutSaleMode.local;

  @override
  void dispose() {
    _seedPriceController.dispose();
    _actualGoodPeanutController.dispose();
    _labOilPercentController.dispose();
    _cakeRateController.dispose();
    _cakeOilPercentController.dispose();
    _cakeProteinPercentController.dispose();
    _cakeFfaPercentController.dispose();
    _oilFfaPercentController.dispose();
    super.dispose();
  }

  double? _parseNumber(String value) {
    final normalized = value.replaceAll(',', '').trim();
    if (normalized.isEmpty) {
      return null;
    }
    return double.tryParse(normalized);
  }

  Future<void> _calculate() async {
    final text = AppText(widget.language);
    final seedPrice = _parseNumber(_seedPriceController.text);
    final actualGoodPeanut = _parseNumber(_actualGoodPeanutController.text);
    final labOilPercent = _parseNumber(_labOilPercentController.text);
    final cakeRate = _parseNumber(_cakeRateController.text);
    final cakeOilPercent = _parseNumber(_cakeOilPercentController.text);
    final cakeProteinPercent = _parseNumber(_cakeProteinPercentController.text);
    final cakeFfaPercent = _parseNumber(_cakeFfaPercentController.text);
    final oilFfaPercent = _parseNumber(_oilFfaPercentController.text);

    final hasRequiredInputs = [
      seedPrice,
      actualGoodPeanut,
      labOilPercent,
    ].every((value) => value != null);
    final allOptionalFieldsEmpty = [
      cakeRate,
      cakeOilPercent,
      cakeProteinPercent,
      cakeFfaPercent,
      oilFfaPercent,
    ].every((value) => value == null);

    if (!hasRequiredInputs) {
      setState(() {
        _error = text.enterValidNumbers;
        _result = null;
        _showDetails = false;
      });
      return;
    }
    if (actualGoodPeanut! <= 0 || labOilPercent == null || labOilPercent <= 0 || widget.settings.peanut.oilKg <= 0) {
      setState(() {
        _error = text.peanutPositiveNumbersError;
        _result = null;
        _showDetails = false;
      });
      return;
    }
    if (allOptionalFieldsEmpty) {
      final skip = await showDialog<bool>(
        context: context,
        barrierColor: Colors.black.withValues(alpha: 0.42),
        builder: (ctx) => AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 22),
          titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
          contentPadding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
          title: Text(
            text.validationTitle,
            style: Theme.of(ctx).dialogTheme.titleTextStyle,
          ),
          content: Text(
            text.isGujarati
                ? 'વૈકલ્પિક ફીલ્ડ્સ ખાલી છે. શું તમે તેને સ્કિપ કરીને ગણતરી ચાલુ રાખવા માંગો છો?'
                : 'Optional fields are empty. Do you want to skip them and continue the calculation?',
            style: Theme.of(ctx).dialogTheme.contentTextStyle,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              style: TextButton.styleFrom(
                foregroundColor: kAppGreenSoft,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              child: Text(text.isGujarati ? 'રદ કરો' : 'Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: kAppGreenSoft,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
              child: Text(text.isGujarati ? 'સ્કિપ કરો' : 'Skip'),
            ),
          ],
        ),
      );

      if (skip != true) {
        setState(() {
          _error = text.enterValidNumbers;
          _result = null;
          _showDetails = false;
        });
        return;
      }
    }

    final result = PeanutOilCalculationResult.calculate(
      seedPricePerKg: seedPrice!,
      actualGoodPeanutGm: actualGoodPeanut,
      labOilPercent: labOilPercent,
      cakeRatePerKg: cakeRate,
      cakeOilPercent: cakeOilPercent,
      cakeProteinPercent: cakeProteinPercent,
      cakeFfaPercent: cakeFfaPercent,
      oilFfaPercent: oilFfaPercent,
      saleMode: _saleMode,
      settings: widget.settings,
    );

    setState(() {
      _error = null;
      _result = result;
      _showDetails = false;
    });

    widget.onHistoryAdd(
      HistoryEntry(
        product: 'Peanut Oil',
        createdAtIso: DateTime.now().toIso8601String(),
        input: {
          'seedPricePerKg': seedPrice,
          'actualGoodPeanutGm': actualGoodPeanut,
          'labOilPercent': labOilPercent,
          'cakeRatePerKg': cakeRate ?? 0,
          'cakeOilPercent': cakeOilPercent ?? 0,
          'cakeProteinPercent': cakeProteinPercent ?? 0,
          'cakeFfaPercent': cakeFfaPercent ?? 0,
          'oilFfaPercent': oilFfaPercent ?? 0,
        },
        summary: {
          'saleMode': _saleMode == PeanutSaleMode.local ? 0 : 1,
          'breakEvenOilRate': result.breakEvenOilRate,
          'breakEvenOilRateWithFfa': result.breakEvenOilRateWithFfa,
          'totalRecoverableAmount': result.totalRecoverableAmount,
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = AppText(widget.language);
    final result = _result;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text.peanutHeading,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: const Color(0xFFD3E6B3),
                  letterSpacing: 1,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            text.peanutTitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFFF4F6EC),
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            text.peanutSubtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFFD6DDCA),
                  height: 1.5,
                ),
          ),
          const SizedBox(height: 24),
          SectionCard(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<PeanutSaleMode>(
                    segments: [
                      ButtonSegment<PeanutSaleMode>(
                        value: PeanutSaleMode.local,
                        label: Text(text.localSaleMode),
                      ),
                      ButtonSegment<PeanutSaleMode>(
                        value: PeanutSaleMode.southIndia,
                        label: Text(text.southIndiaSaleMode),
                      ),
                    ],
                    selected: {_saleMode},
                    onSelectionChanged: (selection) {
                      setState(() {
                        _saleMode = selection.first;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                InputField(
                  controller: _seedPriceController,
                  label: text.peanutSeedPriceLabel,
                  helper: text.currencyHelper,
                ),
                InputField(
                  controller: _actualGoodPeanutController,
                  label: text.actualGoodPeanutLabel,
                  helper: text.peanutGramHelper,
                ),
                InputField(
                  controller: _labOilPercentController,
                  label: text.labOilPercentLabel,
                  helper: text.percentHelper + text.optionalSuffix,
                ),
                InputField(
                  controller: _cakeRateController,
                  label: text.peanutCakeRateLabel,
                  helper: text.currencyHelper + text.optionalSuffix,
                ),
                InputField(
                  controller: _cakeOilPercentController,
                  label: text.cakeOilPercentLabel,
                  helper: text.percentHelper + text.optionalSuffix,
                ),
                InputField(
                  controller: _cakeProteinPercentController,
                  label: text.cakeProteinPercentLabel,
                  helper: text.percentHelper + text.optionalSuffix,
                ),
                InputField(
                  controller: _cakeFfaPercentController,
                  label: text.cakeFfaPercentLabel,
                  helper: _saleMode == PeanutSaleMode.local
                      ? text.percentHelper + text.optionalSuffix
                      : text.southIndiaFfaIgnoredHelper,
                ),
                InputField(
                  controller: _oilFfaPercentController,
                  label: text.oilFfaPercentLabel,
                  helper: text.percentHelper + text.optionalSuffix,
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _calculate,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF18392A),
                      foregroundColor: const Color(0xFFF4F6EC),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(text.calculateButton),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (_error != null)
            MessageCard(
              title: text.validationTitle,
              body: _error!,
              backgroundColor: const Color(0xFFF4D3CB),
              titleColor: const Color(0xFF632F23),
              bodyColor: const Color(0xFF78463B),
            ),
          if (result != null) ...[
            ResultCard(
              label: text.breakEvenOilRateLabel,
              value: 'Rs ${result.breakEvenOilRate.toCurrency()}',
            ),
            const SizedBox(height: 12),
            ResultCard(
              label: text.breakEvenOilRateWithFfaLabel,
              value: 'Rs ${result.breakEvenOilRateWithFfa.toCurrency()}',
            ),
            const SizedBox(height: 12),
            ResultCard(
              label: text.totalRecoverableAmountLabel,
              value: 'Rs ${result.totalRecoverableAmount.toCurrency()}',
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _showDetails = !_showDetails;
                  });
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFF4F6EC),
                  side: const BorderSide(color: Color(0xFFD3E6B3)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  _showDetails
                      ? text.hideDetailedCalculation
                      : text.showDetailedCalculation,
                ),
              ),
            ),
            if (_showDetails) ...[
              const SizedBox(height: 12),
              SectionCard(
                dark: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text.detailedCalculationTitle,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 12),
                    BreakdownRow(
                      label: text.detailSeedCost,
                      value: result.seedCost.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailQualityAdjustedSeedCost,
                      value: result.qualityAdjustedSeedCost.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCorrectedOilPercent,
                      value: result.correctedOilPercent.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCostAtMinimumOilCondition,
                      value: result.costAtMinimumOilCondition.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeMarketMode,
                      value: result.saleModeLabel(text),
                    ),
                    BreakdownRow(
                      label: text.detailCakeCombinedPercent,
                      value: result.cakeCombinedPercent.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeOilProteinDiff,
                      value: result.cakeOilProteinDifference.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeFfaDiff,
                      value: result.ffaDifference.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeCnDnPercent,
                      value: result.creditDebitPercent.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeAdjustedRate,
                      value: result.adjustedCakeRate.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeNetRate,
                      value: result.netCakeRate.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeSalesRecovery,
                      value: result.cakeSalesRecovery.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailAmountBeforeInterest,
                      value: result.amountBeforeInterest.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailAmountAfterInterest,
                      value: result.amountAfterInterest.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailBaseOilBreakEven,
                      value: result.baseOilBreakEven.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailBreakEvenBeforeFfa,
                      value: result.breakEvenOilRate.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilFfaDeductionPerKg,
                      value: result.ffaDeductionPerKg.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailBreakEvenAfterFfa,
                      value: result.breakEvenOilRateWithFfa.toCurrency(),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
