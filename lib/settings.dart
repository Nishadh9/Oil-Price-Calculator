import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app_build_info.dart';
import 'deploy_info.dart';
import 'shared.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.language,
    required this.settings,
    required this.previousSettings,
    required this.onLanguageChanged,
    required this.onSettingsChanged,
  });

  final AppLanguage language;
  final FormulaSettings settings;
  final FormulaSettings? previousSettings;
  final ValueChanged<AppLanguage> onLanguageChanged;
  final ValueChanged<FormulaSettings> onSettingsChanged;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final List<bool> _settingSections = [true, false];
  DeployInfo? _latestDeployInfo;
  bool _versionLoading = true;
  bool _updateAvailable = false;
  late final TextEditingController _kapciDiscountPercentController;
  late final TextEditingController _extractionDivisorController;
  late final TextEditingController _extractionMultiplierController;
  late final TextEditingController _finalDiscountPercentController;
  late final TextEditingController _batchMultiplierController;
  late final TextEditingController _extraExpenseController;
  late final TextEditingController _oilQuantityController;
  late final TextEditingController _oilLossPercentController;
  late final TextEditingController _cakeQuantityController;
  late final TextEditingController _shellQuantityController;
  late final TextEditingController _oilThresholdController;
  late final TextEditingController _oilDivisorController;
  late final TextEditingController _peanutSeedInputKgController;
  late final TextEditingController _peanutCakeKgController;
  late final TextEditingController _peanutOilKgController;
  late final TextEditingController _peanutShellKgController;
  late final TextEditingController _goodPeanutConditionGmController;
  late final TextEditingController _goodPeanutSampleGmController;
  late final TextEditingController _minimumPeanutOilPercentController;
  late final TextEditingController _peanutOilFixPercentController;
  late final TextEditingController _cakeRateDeductionController;
  late final TextEditingController _peanutInterestPercentController;
  late final TextEditingController _finalOilMarkupPercentController;
  late final TextEditingController _cakeOilProteinTargetPercentController;
  late final TextEditingController _southIndiaCakeTargetPercentController;
  late final TextEditingController _cakeFfaConditionPercentController;
  late final TextEditingController _oilFfaConditionPercentController;
  late final TextEditingController _oilFfaDeductionAmountController;
  late final TextEditingController _oilFfaDeductionWeightKgController;
  late final TextEditingController _oilFfaDeductionStepPercentController;

  String _formatSettingValue(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  void _applySettingsToControllers(FormulaSettings settings) {
    _kapciDiscountPercentController.text =
        _formatSettingValue(settings.kapci.discountPercent);
    _extractionDivisorController.text =
        _formatSettingValue(settings.kapci.oilConditionPercent);
    _extractionMultiplierController.text =
        _formatSettingValue(settings.kapci.labReportOilPercent);
    _finalDiscountPercentController.text =
        _formatSettingValue(settings.kapci.finalDiscountPercent);
    _batchMultiplierController.text =
        _formatSettingValue(settings.kapci.batchMultiplier);
    _extraExpenseController.text =
        _formatSettingValue(settings.kapci.extraExpense);
    _oilQuantityController.text =
        _formatSettingValue(settings.kapci.oilQuantity);
    _oilLossPercentController.text =
        _formatSettingValue(settings.kapci.oilSalesLossPercent);
    _cakeQuantityController.text =
        _formatSettingValue(settings.kapci.cakeQuantity);
    _shellQuantityController.text =
        _formatSettingValue(settings.kapci.shellKgPer100KgKapaci);
    _peanutSeedInputKgController.text =
        _formatSettingValue(settings.peanut.seedInputKg);
    _peanutCakeKgController.text = _formatSettingValue(settings.peanut.cakeKg);
    _peanutOilKgController.text = _formatSettingValue(settings.peanut.oilKg);
    _peanutShellKgController.text =
        _formatSettingValue(settings.peanut.shellKg);
    _goodPeanutConditionGmController.text =
        _formatSettingValue(settings.peanut.goodPeanutConditionGm);
    _goodPeanutSampleGmController.text =
        _formatSettingValue(settings.peanut.goodPeanutSampleGm);
    _minimumPeanutOilPercentController.text =
        _formatSettingValue(settings.peanut.minimumOilPercent);
    _peanutOilFixPercentController.text =
        _formatSettingValue(settings.peanut.oilFixPercent);
    _cakeRateDeductionController.text =
        _formatSettingValue(settings.cakeSelling.rateDeductionPerKg);
    _peanutInterestPercentController.text =
        _formatSettingValue(settings.peanut.interestPercent);
    _finalOilMarkupPercentController.text =
        _formatSettingValue(settings.cakeSelling.finalMarkupPercent);
    _cakeOilProteinTargetPercentController.text =
        _formatSettingValue(settings.cakeSelling.localOilProteinTargetPercent);
    _southIndiaCakeTargetPercentController.text = _formatSettingValue(
        settings.cakeSelling.southIndiaOilProteinTargetPercent);
    _cakeFfaConditionPercentController.text =
        _formatSettingValue(settings.cakeSelling.localFfaConditionPercent);
    _oilFfaConditionPercentController.text =
        _formatSettingValue(settings.oilSelling.localFfaConditionPercent);
    _oilFfaDeductionAmountController.text =
        _formatSettingValue(settings.oilSelling.deductionAmountPerStep);
    _oilFfaDeductionWeightKgController.text =
        _formatSettingValue(settings.oilSelling.deductionWeightKg);
    _oilFfaDeductionStepPercentController.text =
        _formatSettingValue(settings.oilSelling.deductionStepPercent);
  }

  @override
  void initState() {
    super.initState();
    _loadDeployInfo();
    final settings = widget.settings;
    _kapciDiscountPercentController = TextEditingController(
        text: _formatSettingValue(settings.kapci.discountPercent));
    _extractionDivisorController = TextEditingController(
        text: _formatSettingValue(settings.kapci.oilConditionPercent));
    _extractionMultiplierController = TextEditingController(
        text: _formatSettingValue(settings.kapci.labReportOilPercent));
    _finalDiscountPercentController = TextEditingController(
        text: _formatSettingValue(settings.kapci.finalDiscountPercent));
    _batchMultiplierController = TextEditingController(
        text: _formatSettingValue(settings.kapci.batchMultiplier));
    _extraExpenseController = TextEditingController(
        text: _formatSettingValue(settings.kapci.extraExpense));
    _oilQuantityController = TextEditingController(
        text: _formatSettingValue(settings.kapci.oilQuantity));
    _oilLossPercentController = TextEditingController(
        text: _formatSettingValue(settings.kapci.oilSalesLossPercent));
    _cakeQuantityController = TextEditingController(
        text: _formatSettingValue(settings.kapci.cakeQuantity));
    _shellQuantityController = TextEditingController(
        text: _formatSettingValue(settings.kapci.shellKgPer100KgKapaci));
    _oilThresholdController = TextEditingController(text: '1000');
    _oilDivisorController = TextEditingController(text: '10');
    _peanutSeedInputKgController = TextEditingController(
        text: _formatSettingValue(settings.peanut.seedInputKg));
    _peanutCakeKgController = TextEditingController(
        text: _formatSettingValue(settings.peanut.cakeKg));
    _peanutOilKgController =
        TextEditingController(text: _formatSettingValue(settings.peanut.oilKg));
    _peanutShellKgController = TextEditingController(
        text: _formatSettingValue(settings.peanut.shellKg));
    _goodPeanutConditionGmController = TextEditingController(
        text: _formatSettingValue(settings.peanut.goodPeanutConditionGm));
    _goodPeanutSampleGmController = TextEditingController(
        text: _formatSettingValue(settings.peanut.goodPeanutSampleGm));
    _minimumPeanutOilPercentController = TextEditingController(
        text: _formatSettingValue(settings.peanut.minimumOilPercent));
    _peanutOilFixPercentController = TextEditingController(
        text: _formatSettingValue(settings.peanut.oilFixPercent));
    _cakeRateDeductionController = TextEditingController(
        text: _formatSettingValue(settings.cakeSelling.rateDeductionPerKg));
    _peanutInterestPercentController = TextEditingController(
        text: _formatSettingValue(settings.peanut.interestPercent));
    _finalOilMarkupPercentController = TextEditingController(
        text: _formatSettingValue(settings.cakeSelling.finalMarkupPercent));
    _cakeOilProteinTargetPercentController = TextEditingController(
        text: _formatSettingValue(
            settings.cakeSelling.localOilProteinTargetPercent));
    _southIndiaCakeTargetPercentController = TextEditingController(
        text: _formatSettingValue(
            settings.cakeSelling.southIndiaOilProteinTargetPercent));
    _cakeFfaConditionPercentController = TextEditingController(
        text: _formatSettingValue(settings.cakeSelling.localFfaConditionPercent));
    _oilFfaConditionPercentController = TextEditingController(
        text: _formatSettingValue(settings.oilSelling.localFfaConditionPercent));
    _oilFfaDeductionAmountController = TextEditingController(
        text: _formatSettingValue(settings.oilSelling.deductionAmountPerStep));
    _oilFfaDeductionWeightKgController = TextEditingController(
        text: _formatSettingValue(settings.oilSelling.deductionWeightKg));
    _oilFfaDeductionStepPercentController = TextEditingController(
        text: _formatSettingValue(settings.oilSelling.deductionStepPercent));
  }

  @override
  void didUpdateWidget(covariant SettingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.settings != widget.settings) {
      _applySettingsToControllers(widget.settings);
    }
  }

  Future<void> _loadDeployInfo() async {
    if (!kIsWeb) {
      if (mounted) {
        setState(() {
          _versionLoading = false;
        });
      }
      return;
    }

    final latest = await fetchLatestDeployInfo();
    final runningId = AppBuildInfo.isEmbedded
        ? AppBuildInfo.deployId
        : readRunningDeployId();
    if (!mounted) {
      return;
    }

    setState(() {
      _latestDeployInfo = latest;
      _versionLoading = false;
      _updateAvailable = latest != null &&
          runningId != null &&
          runningId.isNotEmpty &&
          runningId != latest.deployId;
    });
  }

  Future<void> _refreshToLatestVersion() async {
    final latest = await fetchLatestDeployInfo();
    if (!mounted || latest == null) {
      return;
    }

    reloadForLatestDeploy(latest.deployId);
  }

  @override
  void dispose() {
    _kapciDiscountPercentController.dispose();
    _extractionDivisorController.dispose();
    _extractionMultiplierController.dispose();
    _finalDiscountPercentController.dispose();
    _batchMultiplierController.dispose();
    _extraExpenseController.dispose();
    _oilQuantityController.dispose();
    _oilLossPercentController.dispose();
    _cakeQuantityController.dispose();
    _shellQuantityController.dispose();
    _oilThresholdController.dispose();
    _oilDivisorController.dispose();
    _peanutSeedInputKgController.dispose();
    _peanutCakeKgController.dispose();
    _peanutOilKgController.dispose();
    _peanutShellKgController.dispose();
    _goodPeanutConditionGmController.dispose();
    _goodPeanutSampleGmController.dispose();
    _minimumPeanutOilPercentController.dispose();
    _peanutOilFixPercentController.dispose();
    _cakeRateDeductionController.dispose();
    _peanutInterestPercentController.dispose();
    _finalOilMarkupPercentController.dispose();
    _cakeOilProteinTargetPercentController.dispose();
    _southIndiaCakeTargetPercentController.dispose();
    _cakeFfaConditionPercentController.dispose();
    _oilFfaConditionPercentController.dispose();
    _oilFfaDeductionAmountController.dispose();
    _oilFfaDeductionWeightKgController.dispose();
    _oilFfaDeductionStepPercentController.dispose();
    super.dispose();
  }

  double? _parse(String value) => double.tryParse(value.trim());

  FormulaSettings? _currentFormSettings() {
    final values = [
      _parse(_kapciDiscountPercentController.text),
      _parse(_extractionDivisorController.text),
      _parse(_extractionMultiplierController.text),
      _parse(_finalDiscountPercentController.text),
      _parse(_batchMultiplierController.text),
      _parse(_extraExpenseController.text),
      _parse(_oilQuantityController.text),
      _parse(_oilLossPercentController.text),
      _parse(_cakeQuantityController.text),
      _parse(_shellQuantityController.text),
      _parse(_oilThresholdController.text),
      _parse(_oilDivisorController.text),
      _parse(_peanutSeedInputKgController.text),
      _parse(_peanutCakeKgController.text),
      _parse(_peanutOilKgController.text),
      _parse(_peanutShellKgController.text),
      _parse(_goodPeanutConditionGmController.text),
      _parse(_goodPeanutSampleGmController.text),
      _parse(_minimumPeanutOilPercentController.text),
      _parse(_peanutOilFixPercentController.text),
      _parse(_cakeRateDeductionController.text),
      _parse(_peanutInterestPercentController.text),
      _parse(_finalOilMarkupPercentController.text),
      _parse(_cakeOilProteinTargetPercentController.text),
      _parse(_southIndiaCakeTargetPercentController.text),
      _parse(_cakeFfaConditionPercentController.text),
      _parse(_oilFfaConditionPercentController.text),
      _parse(_oilFfaDeductionAmountController.text),
      _parse(_oilFfaDeductionWeightKgController.text),
      _parse(_oilFfaDeductionStepPercentController.text),
    ];

    if (values.any((value) => value == null)) {
      return null;
    }

    return FormulaSettings(
      kapci: KapciSettings(
        discountPercent: values[0]!,
        oilConditionPercent: values[1]!,
        labReportOilPercent: values[2]!,
        finalDiscountPercent: values[3]!,
        batchMultiplier: values[4]!,
        extraExpense: values[5]!,
        oilQuantity: values[6]!,
        oilSalesLossPercent: values[7]!,
        cakeQuantity: values[8]!,
        shellKgPer100KgKapaci: values[9]!,
      ),
      peanut: PeanutProductionSettings(
        seedInputKg: values[12]!,
        cakeKg: values[13]!,
        oilKg: values[14]!,
        shellKg: values[15]!,
        goodPeanutConditionGm: values[16]!,
        goodPeanutSampleGm: values[17]!,
        minimumOilPercent: values[18]!,
        oilFixPercent: values[19]!,
        interestPercent: values[21]!,
      ),
      cakeSelling: CakeSellingSettings(
        rateDeductionPerKg: values[20]!,
        finalMarkupPercent: values[22]!,
        localOilProteinTargetPercent: values[23]!,
        southIndiaOilProteinTargetPercent: values[24]!,
        localFfaConditionPercent: values[25]!,
      ),
      oilSelling: OilSellingSettings(
        localFfaConditionPercent: values[26]!,
        deductionAmountPerStep: values[27]!,
        deductionWeightKg: values[28]!,
        deductionStepPercent: values[29]!,
      ),
    );
  }

  void _saveSettings() {
    final text = AppText(widget.language);
    final settings = _currentFormSettings();
    if (settings == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(text.enterValidSettings)),
      );
      return;
    }

    widget.onSettingsChanged(settings);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text.settingsSaved)),
    );
  }

  void _resetToDefaults() {
    final text = AppText(widget.language);
    const defaultSettings = FormulaSettings();
    _applySettingsToControllers(defaultSettings);
    widget.onSettingsChanged(defaultSettings);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text.settingsReset)),
    );
  }

  void _restorePreviousSettings() {
    final previousSettings = widget.previousSettings;
    if (previousSettings == null) {
      return;
    }

    final text = AppText(widget.language);
    _applySettingsToControllers(previousSettings);
    widget.onSettingsChanged(previousSettings);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text.previousSettingsRestored)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = AppText(widget.language);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (kIsWeb)
            SectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text.appVersionTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF163726),
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 10),
                  if (_versionLoading)
                    Text(
                      text.versionChecking,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF496052),
                          ),
                    )
                  else if (_latestDeployInfo == null)
                    Text(
                      text.versionUnavailable,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF496052),
                          ),
                    )
                  else ...[
                    Text(
                      '${text.deployedAtIstLabel}: ${_latestDeployInfo!.deployedAtIst}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: const Color(0xFF163726),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    if (AppBuildInfo.isEmbedded) ...[
                      const SizedBox(height: 6),
                      Text(
                        '${text.runningCodeBuiltAtLabel}: ${AppBuildInfo.deployedAtIst}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF496052),
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    Text(
                      '${text.appVersionTitle}: ${_latestDeployInfo!.appVersion}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF496052),
                          ),
                    ),
                  ],
                  if (_updateAvailable) ...[
                    const SizedBox(height: 12),
                    Text(
                      text.codeOutdatedWarning,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF8A3B2C),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      text.latestVersionAvailable,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF8A3B2C),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _refreshToLatestVersion,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF8A3B2C),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(text.getLatestVersion),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          if (kIsWeb) const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text.languageTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF163726),
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 10),
                SegmentedButton<AppLanguage>(
                  segments: [
                    ButtonSegment<AppLanguage>(
                      value: AppLanguage.english,
                      label: Text(text.english),
                    ),
                    ButtonSegment<AppLanguage>(
                      value: AppLanguage.gujarati,
                      label: Text(text.gujarati),
                    ),
                  ],
                  selected: {widget.language},
                  onSelectionChanged: (selection) {
                    widget.onLanguageChanged(selection.first);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SegmentedButton<int>(
                  segments: [
                    ButtonSegment<int>(
                      value: 0,
                      label: Text(text.formulaSettingsTab),
                    ),
                    ButtonSegment<int>(
                      value: 1,
                      label: Text(text.peanutSettingsTab),
                    ),
                  ],
                  selected: {
                    _settingSections.indexWhere((item) => item),
                  },
                  onSelectionChanged: (selection) {
                    setState(() {
                      _settingSections[0] = selection.first == 0;
                      _settingSections[1] = selection.first == 1;
                    });
                  },
                ),
                const SizedBox(height: 16),
                if (_settingSections[0]) ...[
                  Text(
                    text.formulaSettingsTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF163726),
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 14),
                  InputField(
                    controller: _kapciDiscountPercentController,
                    label: text.kapciDiscountSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _extractionDivisorController,
                    label: text.extractionDivisorSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _extractionMultiplierController,
                    label: text.extractionMultiplierSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _finalDiscountPercentController,
                    label: text.finalDiscountSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _batchMultiplierController,
                    label: text.batchMultiplierSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _extraExpenseController,
                    label: text.extraExpenseSetting,
                    helper: text.currencyHelper,
                  ),
                  InputField(
                    controller: _oilQuantityController,
                    label: text.oilQuantitySetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _oilLossPercentController,
                    label: text.oilLossSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _cakeQuantityController,
                    label: text.cakeQuantitySetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _shellQuantityController,
                    label: text.shellQuantitySetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _oilThresholdController,
                    label: text.oilThresholdSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _oilDivisorController,
                    label: text.oilDivisorSetting,
                    helper: text.numberHelper,
                  ),
                ] else ...[
                  Text(
                    text.peanutSettingsTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF163726),
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 14),
                  InputField(
                    controller: _peanutSeedInputKgController,
                    label: text.peanutSeedInputKgSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _peanutCakeKgController,
                    label: text.peanutCakeKgSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _peanutOilKgController,
                    label: text.peanutOilKgSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _peanutShellKgController,
                    label: text.peanutShellKgSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _goodPeanutConditionGmController,
                    label: text.goodPeanutConditionSetting,
                    helper: text.peanutGramHelper,
                  ),
                  InputField(
                    controller: _goodPeanutSampleGmController,
                    label: text.goodPeanutSampleSetting,
                    helper: text.peanutGramHelper,
                  ),
                  InputField(
                    controller: _minimumPeanutOilPercentController,
                    label: text.minimumPeanutOilPercentSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _peanutOilFixPercentController,
                    label: text.peanutOilFixPercentSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _cakeRateDeductionController,
                    label: text.cakeRateDeductionSetting,
                    helper: text.currencyHelper,
                  ),
                  InputField(
                    controller: _peanutInterestPercentController,
                    label: text.peanutInterestPercentSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _finalOilMarkupPercentController,
                    label: text.finalOilMarkupPercentSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _cakeOilProteinTargetPercentController,
                    label: text.cakeOilProteinTargetSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _southIndiaCakeTargetPercentController,
                    label: text.southIndiaCakeTargetSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _cakeFfaConditionPercentController,
                    label: text.cakeFfaConditionSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _oilFfaConditionPercentController,
                    label: text.oilFfaConditionSetting,
                    helper: text.percentHelper,
                  ),
                  InputField(
                    controller: _oilFfaDeductionAmountController,
                    label: text.oilFfaDeductionAmountSetting,
                    helper: text.currencyHelper,
                  ),
                  InputField(
                    controller: _oilFfaDeductionWeightKgController,
                    label: text.oilFfaDeductionWeightSetting,
                    helper: text.numberHelper,
                  ),
                  InputField(
                    controller: _oilFfaDeductionStepPercentController,
                    label: text.oilFfaDeductionStepSetting,
                    helper: text.percentHelper,
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _resetToDefaults,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF18392A),
                          side: const BorderSide(color: Color(0xFF18392A)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(text.resetSettings),
                      ),
                    ),
                    if (widget.previousSettings != null) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _restorePreviousSettings,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF18392A),
                            side: const BorderSide(color: Color(0xFF18392A)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(text.restorePreviousSettings),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _saveSettings,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF18392A),
                      foregroundColor: const Color(0xFFF4F6EC),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(text.saveSettings),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
