import 'package:flutter/material.dart';

import 'shared.dart';

class OilCalculatorPage extends StatefulWidget {
  const OilCalculatorPage({
    super.key,
    required this.language,
    required this.settings,
    required this.onHistoryAdd,
  });

  final AppLanguage language;
  final FormulaSettings settings;
  final ValueChanged<HistoryEntry> onHistoryAdd;

  @override
  State<OilCalculatorPage> createState() => _OilCalculatorPageState();
}

class _OilCalculatorPageState extends State<OilCalculatorPage> {
  final TextEditingController _kapciController = TextEditingController();
  final TextEditingController _kapciDiscountController =
      TextEditingController();
  final TextEditingController _extractionDivisorController =
      TextEditingController();
  
  final TextEditingController _oilController = TextEditingController();
  final TextEditingController _cakeController = TextEditingController();
  final TextEditingController _labOilPercentController =
      TextEditingController();
  final TextEditingController _cakeOilPercentController =
      TextEditingController();
  final TextEditingController _cakeProteinPercentController =
      TextEditingController();
  final TextEditingController _cakeFfaPercentController =
      TextEditingController();
  final TextEditingController _oilFfaPercentController =
      TextEditingController();
  final TextEditingController _shellRateController = TextEditingController();

  CalculationResult? _result;
  String? _error;
  bool _showDetails = false;
  PeanutSaleMode _saleMode = PeanutSaleMode.local;

  @override
  void initState() {
    super.initState();
    _kapciDiscountController.text =
        widget.settings.kapci.discountPercent.toStringAsFixed(0);
    _extractionDivisorController.text =
        widget.settings.kapci.oilConditionPercent.toStringAsFixed(0);
    
  }

  @override
  void dispose() {
    _kapciController.dispose();
    _kapciDiscountController.dispose();
    _extractionDivisorController.dispose();
    _oilController.dispose();
    _cakeController.dispose();
    _labOilPercentController.dispose();
    _cakeOilPercentController.dispose();
    _cakeProteinPercentController.dispose();
    _cakeFfaPercentController.dispose();
    _oilFfaPercentController.dispose();
    _shellRateController.dispose();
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
    final kapciRate = _parseNumber(_kapciController.text);
    final kapciDiscountPercent = _parseNumber(_kapciDiscountController.text);
    final extractionDivisor = _parseNumber(_extractionDivisorController.text);
    
    final oilRate = _parseNumber(_oilController.text);
    final cakeRate = _parseNumber(_cakeController.text);
    final labOilPercent = _parseNumber(_labOilPercentController.text);
    final cakeOilPercent = _parseNumber(_cakeOilPercentController.text);
    final cakeProteinPercent = _parseNumber(_cakeProteinPercentController.text);
    final cakeFfaPercent = _parseNumber(_cakeFfaPercentController.text);
    final oilFfaPercent = _parseNumber(_oilFfaPercentController.text);
    final shellRatePer20Kg = _parseNumber(_shellRateController.text);

    final hasRequiredInputs = [
      kapciRate,
      kapciDiscountPercent,
      extractionDivisor,
      oilRate,
      cakeRate,
      labOilPercent,
      shellRatePer20Kg,
    ].every((value) => value != null);

    if (!hasRequiredInputs) {
      setState(() {
        _error = text.enterValidNumbers;
        _result = null;
        _showDetails = false;
      });
      return;
    }
    if (labOilPercent == null || labOilPercent <= 0) {
      setState(() {
        _error = text.peanutPositiveNumbersError;
        _result = null;
        _showDetails = false;
      });
      return;
    }

    // If sale mode is local and oil FFA is missing, ask user confirmation to skip FFA deduction
    if (_saleMode == PeanutSaleMode.local && oilFfaPercent == null) {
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
          content: Text(text.isGujarati
              ? 'ઓઈલ FFA ખાલી છે. શું તમે FFA કપાતને સ્કિપ કરવાં માંગો છો?'
              : 'Oil FFA is missing. Do you want to skip FFA deduction?',
              style: Theme.of(ctx).dialogTheme.contentTextStyle),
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

    final extractionMultiplierValue = labOilPercent;

    final result = CalculationResult.calculate(
      kapciRate20Kg: kapciRate!,
      kapciDiscountPercent: kapciDiscountPercent!,
      extractionDivisor: extractionDivisor!,
      extractionMultiplier: extractionMultiplierValue,
      oilRatePerKg: oilRate!,
      labOilPercent: labOilPercent,
      cakeRatePerKg: cakeRate!,
      cakeOilPercent: cakeOilPercent,
      cakeProteinPercent: cakeProteinPercent,
      cakeFfaPercent: cakeFfaPercent,
      oilFfaPercent: oilFfaPercent,
      shellRatePer20Kg: shellRatePer20Kg!,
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
        product: 'Oil',
        createdAtIso: DateTime.now().toIso8601String(),
        input: {
          'kapciRate20Kg': kapciRate,
          'kapciDiscountPercent': kapciDiscountPercent,
          'extractionDivisor': extractionDivisor,
          'extractionMultiplier': extractionMultiplierValue,
          'oilRatePerKg': oilRate,
          'cakeRatePerKg': cakeRate,
          'labOilPercent': labOilPercent,
          'cakeOilPercent': cakeOilPercent ?? 0,
          'cakeProteinPercent': cakeProteinPercent ?? 0,
          'cakeFfaPercent': cakeFfaPercent ?? 0,
          'oilFfaPercent': oilFfaPercent ?? 0,
          'shellRatePer20Kg': shellRatePer20Kg,
        },
        summary: {
          'saleMode': _saleMode == PeanutSaleMode.local ? 0 : 1,
          'totalCost': result.totalCost,
          'totalSales': result.totalSales,
          'difference': result.difference,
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
            text.oilCalculatorHeading,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: const Color(0xFFD3E6B3),
                  letterSpacing: 1.0,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            text.oilCalculatorTitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: const Color(0xFFF4F6EC),
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            text.oilCalculatorSubtitle,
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
                  controller: _kapciController,
                  label: text.kapciRateLabel,
                  helper: text.kapciHelper,
                ),
                InputField(
                  controller: _kapciDiscountController,
                  label: text.kapciDiscountFrontLabel,
                  helper: text.percentHelper,
                ),
                InputField(
                  controller: _extractionDivisorController,
                  label: text.extractionDivisorFrontLabel,
                  helper: text.numberHelper,
                ),
                // extraction multiplier removed (duplicate). Use lab report oil percentage field instead.
                InputField(
                  controller: _labOilPercentController,
                  label: text.labOilPercentLabel,
                  helper: text.percentHelper + text.optionalSuffix,
                ),
                InputField(
                  controller: _oilController,
                  label: text.oilRateLabel,
                  helper: text.kapciOilRateHelper,
                ),
                InputField(
                  controller: _cakeController,
                  label: text.cakeRateLabel,
                  helper: text.cakeHelper,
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
                InputField(
                  controller: _shellRateController,
                  label: text.shellRatePerKgLabel,
                  helper: text.currencyHelper,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                    child: FilledButton(
                    onPressed: _calculate,
                    style: FilledButton.styleFrom(
                      backgroundColor: kAppGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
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
                label: text.totalCostLabel,
                value: 'Rs ${result.totalCost.toCurrency()}'),
            const SizedBox(height: 12),
            ResultCard(
              label: text.totalSellingValueLabel,
              value: 'Rs ${result.totalSales.toCurrency()}',
            ),
            const SizedBox(height: 12),
            ResultCard(
              label: result.difference >= 0
                  ? text.estimatedProfitLabel
                  : text.estimatedLossLabel,
              value: 'Rs ${result.difference.abs().toCurrency()}',
              backgroundColor: result.difference >= 0
                  ? kAppProfit
                  : kAppLoss,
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
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: kAppCreamMuted, width: 2),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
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
                      label: text.detailCakeMarketMode,
                      value: result.kapciRate20Kg.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailQualityAdjustedSeedCost,
                      value: result.costAfterKapciDiscount.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCostAfterKapciDiscount,
                      value: result.costDivExtraction.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailDivideByExtractionDivisor,
                      value: result.costMulExtraction.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailMultiplyByExtractionMultiplier,
                      value: result.afterSubtractOnePercent.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCorrectedOilPercent,
                      value: result.costAtMinimumOilCondition.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCostAtMinimumOilCondition,
                      value: result.finalRateForBatch.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailKapaciShellRecovery,
                      value: result.shellRecovery.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailKapaciBatchCost,
                      value: result.totalCost.toCurrency(),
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
                      value:
                          '${result.creditDebitPercent.toCurrency()}%  (Rs ${result.creditDebitValuePerKg.toCurrency()})',
                    ),
                    BreakdownRow(
                      label: text.detailCakeCnDnValue,
                      value: result.creditDebitValuePerKg.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeNetRate,
                      value: result.netCakeRate.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailCakeSales,
                      value: result.cakeSales.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilBaseSales,
                      value: result.oilSalesBeforeFfa.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilFfaDiff,
                      value: result.oilFfaDifference.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilFfaDeductionPerKg,
                      value: result.ffaDeductionPerKg.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilFfaBatchDeduction,
                      value: result.ffaDeductionTotal.toCurrency(),
                    ),
                    BreakdownRow(
                      label: text.detailOilSalesAfterLoss,
                      value: result.oilSalesAfterFfa.toCurrency(),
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
