import 'package:flutter/material.dart';
import 'dart:math' as math;

const Color kAppGreen = Color(0xFF173D2B);
const Color kAppGreenSoft = Color(0xFF2B5A44);
const Color kAppCream = Color(0xFFF2EDE1);
const Color kAppCreamMuted = Color(0xFFE7E1D3);
const Color kAppTextDark = Color(0xFF1C3E2D);
const Color kAppTextMuted = Color(0xFF5D6F65);
const Color kAppBorder = Color(0xFFD3C8B0);
const Color kAppLoss = Color(0xFFF2D3CB);
const Color kAppProfit = Color(0xFFD7E8D4);
const Color kAppNavBg = Color(0xFFE8EADF);
const Color kAppNavSelected = Color(0xFFD7E8D4);

enum AppLanguage { english('en'), gujarati('gu');

  const AppLanguage(this.code);
  final String code;

  static AppLanguage fromCode(String code) {
    return AppLanguage.values.firstWhere((e) => e.code == code, orElse: () => AppLanguage.english);
  }
}

enum PeanutSaleMode { local, southIndia }

class AppText {
  AppText(this.language);

  final AppLanguage language;

  bool get isGujarati => language == AppLanguage.gujarati;

  String get title => isGujarati ? 'તેલ P&L કેલ્ક્યુલેટર' : 'Oil P&L Calculator';
  String get oilTab => isGujarati ? 'કાપસી તેલ' : 'Kapci oil';
  String get peanutTab => isGujarati ? 'મગફળી તેલ' : 'Peanut oil';
  String get historyTab => isGujarati ? 'ઇતિહાસ' : 'History';
  String get settingsTab => isGujarati ? 'સેટિંગ્સ' : 'Settings';

  String get peanutHeading => isGujarati ? 'મગફળી બીજ તેલ ગણતરી' : 'Peanut seed oil calculation';
  String get peanutTitle => isGujarati ? 'મગફળી તેલ બ્રેકઈવન' : 'Peanut oil break-even';
  String get peanutSubtitle => isGujarati ? 'બેઝ કાલ્ક્યુલેશન' : 'Break-even calculation';

  String get oilCalculatorHeading => isGujarati ? 'ક્રોસ-પ્લેટફોર્મ તેલ કેલ્ક્યુલેટર' : 'Cross-platform Oil Calculator';
  String get calculateButton => isGujarati ? 'કેલ્ક્યુલેટ કરો' : 'Calculate';
  String get enterValidNumbers => isGujarati ? 'બધા ફીલ્ડમાં યોગ્ય નંબર નાખો.' : 'Please enter valid numbers in all fields.';
  String get validationTitle => isGujarati ? 'ઇનપુટ જરૂરી છે' : 'Inputs required';
  String get peanutSeedPriceLabel => isGujarati ? 'મગફળી બીજ દર प्रति કિગ્રા' : 'Peanut seed price per kg';
  String get actualGoodPeanutLabel => isGujarati ? 'વાસ્તવિક સારા દાણા (200 ગ્રામમાંથી)' : 'Actual good peanuts (out of 200gm)';
  String get labOilPercentLabel => isGujarati ? 'લેબ રિપોર્ટ ઓઈલ ટકાવારી' : 'Lab report oil percentage';
  String get peanutCakeRateLabel => isGujarati ? 'ખોળ દર પ્રતિ કિગ્રા' : 'Cake rate per kg';
  String get cakeOilPercentLabel => isGujarati ? 'ખોળ ઓઈલ (%)' : 'Cake oil (%)';
  String get cakeProteinPercentLabel => isGujarati ? 'ખોળ પ્રોટીન (%)' : 'Cake protein (%)';
  String get cakeFfaPercentLabel => isGujarati ? 'ખોળ FFA (%)' : 'Cake FFA (%)';
  String get oilFfaPercentLabel => isGujarati ? 'ઓઈલ FFA (%)' : 'Oil FFA (%)';
  String get localSaleMode => isGujarati ? 'લોકલ' : 'Local';
  String get southIndiaSaleMode => isGujarati ? 'સાઉથ ઇન્ડિયા' : 'South India';

  String get breakEvenOilRateLabel => isGujarati ? 'FFA પહેલા બ્રેકઈવન તેલ દર' : 'Break-even oil rate before FFA';
  String get breakEvenOilRateWithFfaLabel => isGujarati ? 'FFA પછી બ્રેકઈવન તેલ દર' : 'Break-even oil rate after FFA';
  String get totalRecoverableAmountLabel => isGujarati ? 'ઓઈલમાંથી વસૂલ થવાની કુલ રકમ' : 'Total recoverable amount from oil';

  String get percentHelper => isGujarati ? 'ટકાવારી મૂલ્ય' : 'Percentage value';
  String get currencyHelper => isGujarati ? 'ચલણ મૂલ્ય' : 'Currency value';
  String get peanutGramHelper => isGujarati ? 'ગ્રામમાં મૂલ્ય' : 'Value in grams';
  String get showDetailedCalculation => isGujarati ? 'વિગતવાર ગણતરી જુઓ' : 'Show detailed calculation';
  String get hideDetailedCalculation => isGujarati ? 'વિગતવાર ગણતરી છુપાવો' : 'Hide detailed calculation';

  // Cake word in Gujarati requested by user
  String get cakeGujarati => 'ખોળ';
  
  // Additional labels used across the app (keeps compatibility with existing pages)
  String get clearHistory => isGujarati ? 'ઇતિહાસ સાફ કરો' : 'Clear history';
  String get noHistory => isGujarati ? 'હજુ સુધી કોઈ હિસ્ટ્રી નથી.' : 'No calculation history yet.';
  String get enterValidSettings => isGujarati ? 'બધી સેટિંગ્સમાં યોગ્ય નંબર નાખો.' : 'Please enter valid numbers for all settings.';
  String get settingsSaved => isGujarati ? 'સેટિંગ્સ સેવ થઈ ગઈ.' : 'Settings saved.';
  String get settingsReset => isGujarati ? 'ડિફોલ્ટ સેટિંગ્સ ફરીથી લાગુ થઈ.' : 'Default settings restored.';
  String get previousSettingsRestored => isGujarati ? 'પહેલાં સેવ કરેલા મૂલ્યો પાછા આવ્યા.' : 'Previous saved values restored.';
  String get languageTitle => isGujarati ? 'ભાષા' : 'Language';
  String get english => 'English';
  String get gujarati => 'ગુજરાતી';

  String get appVersionTitle => isGujarati ? 'એપ વર્ઝન' : 'App version';
  String get deployedAtIstLabel =>
      isGujarati ? 'સર્વર અપડેટ (IST)' : 'Server update (IST)';
  String get runningCodeBuiltAtLabel =>
      isGujarati ? 'આ ફોન પર ચાલતો કોડ (IST)' : 'Code running on this device (IST)';
  String get codeOutdatedWarning => isGujarati
      ? 'જૂનો એપ કોડ ચાલે છે. નીચેનું બટન દબાવો.'
      : 'Outdated app code is running. Tap the button below.';
  String get settingsFixedNotice => isGujarati
      ? 'જૂની સેવ કરેલી સેટિંગ્સ સુધારી. કૃપા કરીને ફરી ગણતરી કરો.'
      : 'Saved formula settings were corrected. Please calculate again.';
  String get latestVersionAvailable =>
      isGujarati ? 'નવું વર્ઝન ઉપલબ્ધ છે' : 'A newer version is available';
  String get getLatestVersion =>
      isGujarati ? 'નવીનતમ વર્ઝન લાવો' : 'Get latest version';
  String get versionChecking =>
      isGujarati ? 'વર્ઝન તપાસી રહ્યા છીએ...' : 'Checking version...';
  String get versionUnavailable => isGujarati
      ? 'વર્ઝન માહિતી લોડ થઈ શકી નથી'
      : 'Could not load version info';

  String get peanutPositiveNumbersError => isGujarati ? 'મગફળીની ગણતરી માટે માપો યોગ્ય હોવા જોઈએ.' : 'For peanut calculation, values must be positive.';

  String get oilCalculatorTitle => isGujarati ? 'તેલ નફો-નુકસાન ગણતરી' : 'Oil profit and loss calculation';
  String get oilCalculatorSubtitle => isGujarati ? 'મૂલ્યો નાખો, કેલ્ક્યુલેટ કરો અને ضروری વિગતો જુઓ.' : 'Enter values and calculate.';
  String get kapciRateLabel => isGujarati ? 'કાપસી દર (20 કિગ્રા દીઠ)' : 'Kapci rate (per 20kg)';
  String get kapciHelper => isGujarati ? 'ખર્ચની ગણતરી માટેનો મુખ્ય ઇનપુટ.' : 'Main input used for the cost calculation.';
  String get kapciDiscountFrontLabel => isGujarati ? 'ઘાટી (%)' : 'Ghhati (%)';
  String get extractionDivisorFrontLabel => isGujarati ? 'તેલ ટકાવારી કન્ડીશન' : 'Oil percentage condition';
  String get numberHelper => isGujarati ? 'નંબર મૂલ્ય' : 'Numeric value';
  String get optionalSuffix => isGujarati ? ' (વૈકલ્પિક)' : ' (optional)';
  String get oilRateLabel => isGujarati ? 'તેલ દર પ્રતિ કિગ્રા' : 'Oil rate per kg';
  String get kapciOilRateHelper => isGujarati ? 'વેચાણ માટેનો તેલ દર પ્રતિ કિગ્રા.' : 'Oil selling rate per kg.';
  String get cakeRateLabel => isGujarati ? 'ખોળ દર પ્રતિ કિગ્રા' : 'Cake rate per kg';
  String get cakeHelper => isGujarati ? 'ખોળ વેચાણની ગણતરી માટે.' : 'Used for cake sales calculation.';
  String get southIndiaFfaIgnoredHelper => isGujarati ? 'સાઉથ ઇન્ડિયા વેચાણમાં FFA જરૂરી નથી.' : 'FFA is not required for South India sale.';
  String get shellRatePerKgLabel => isGujarati ? 'શેલ કિંમત પ્રતિ 20 કિગ્રા' : 'Shell cost per 20kg';

  String get totalCostLabel => isGujarati ? 'કુલ ખર્ચ' : 'Total Cost';
  String get totalSellingValueLabel => isGujarati ? 'કુલ વેચાણ કિંમત' : 'Total Selling Value';
  String get estimatedProfitLabel => isGujarati ? 'અંદાજિત નફો' : 'Estimated Profit';
  String get estimatedLossLabel => isGujarati ? 'અંદાજિત નુકસાન' : 'Estimated Loss';

  String get detailedCalculationTitle => isGujarati ? 'દરેક સ્ટેજની ગણતરી' : 'Detailed stage-by-stage calculation';
  String get detailCakeMarketMode => isGujarati ? 'સ્ટેપ 1: કાપસી કિંમત (20 કિગ્રા)' : 'Step 1: Kapci price per 20kg';
  String get detailQualityAdjustedSeedCost => isGujarati ? 'સ્ટેપ 2: ઘાટી / લોસ બાદ' : 'Step 2: After ghati / loss deduction';
  String get detailCostAfterKapciDiscount => isGujarati ? 'સ્ટેપ 3: 46 થી ભાગ્યા પછી' : 'Step 3: After dividing by oil condition';
  String get detailDivideByExtractionDivisor => isGujarati ? 'સ્ટેપ 4: વાસ્તવિક ઓઈલ %થી ગુણ્યા પછી' : 'Step 4: After multiplying by actual oil %';
  String get detailMultiplyByExtractionMultiplier => isGujarati ? 'સ્ટેપ 5: 1% ઘટાડ્યા પછી' : 'Step 5: After subtracting 1%';
  String get detailCorrectedOilPercent => isGujarati ? 'સ્ટેપ 6: 5 થી ગુણ્યા પછી' : 'Step 6: After multiplying by 5';
  String get detailCostAtMinimumOilCondition => isGujarati ? 'સ્ટેપ 7: 250 ઉમેર્યા પછી' : 'Step 7: After adding 250';
  String get detailKapaciShellRecovery => isGujarati ? 'સ્ટેપ 8: 5 કિગ્રા શેલ કિંમત' : 'Step 8: Shell price for 5kg';
  String get detailKapaciBatchCost => isGujarati ? 'કુલ ખર્ચ' : 'Total cost';
  String get detailCakeCombinedPercent => isGujarati ? 'ખોળ ઓઈલ + પ્રોટીન %' : 'Cake oil + protein %';
  String get detailCakeOilProteinDiff => isGujarati ? 'ટાર્ગેટ સામે ઓઈલ + પ્રોટીન ફરક' : 'Oil + protein difference vs target';
  String get detailCakeFfaDiff => isGujarati ? 'FFA ફરક' : 'FFA difference';
  String get detailCakeCnDnPercent => isGujarati ? 'ક્રેડિટ / ડેબિટ નોટ %' : 'Credit / debit note %';
  String get detailCakeCnDnValue => isGujarati ? 'ક્રેડિટ / ડેબિટ નોટ રકમ પ્રતિ કિગ્રા' : 'Credit / debit note value per kg';
  String get detailCakeNetRate => isGujarati ? 'કપાત પછી ખોળ દર' : 'Cake net rate after deduction';
  String get detailCakeSales => isGujarati ? 'ખોળ વેચાણ' : 'Cake sales';
  String get detailOilBaseSales => isGujarati ? 'FFA પહેલા ઓઈલ વેચાણ' : 'Oil sales before FFA deduction';
  String get detailOilFfaDiff => isGujarati ? 'ઓઈલ FFA ફરક' : 'Oil FFA difference';
  String get detailOilFfaDeductionPerKg => isGujarati ? 'FFA કપાત પ્રતિ કિગ્રા' : 'FFA deduction per kg';
  String get detailOilFfaBatchDeduction => isGujarati ? 'કુલ FFA કપાત' : 'Total FFA deduction';
  String get detailOilSalesAfterLoss => isGujarati ? 'FFA પછી ઓઈલ વેચાણ' : 'Oil sales after FFA deduction';

  // Peanut detail labels
  String get detailSeedCost => isGujarati ? 'બીજ કિંમત' : 'Seed cost';
  String get detailCakeAdjustedRate => isGujarati ? 'સુધારેલો ખોળ દર' : 'Adjusted cake rate';
  String get detailCakeSalesRecovery => isGujarati ? 'ખોળ વેચાણ પુનઃપ્રાપ્ત' : 'Cake sales recovery';
  String get detailAmountBeforeInterest => isGujarati ? 'વ્યાજ પહેલાં રકમ' : 'Amount before interest';
  String get detailAmountAfterInterest => isGujarati ? 'વ્યાજ પછી રકમ' : 'Amount after interest';
  String get detailBaseOilBreakEven => isGujarati ? 'મૂળ ઓઈલ બ્રેકઈવન' : 'Base oil break-even';
  String get detailBreakEvenBeforeFfa => isGujarati ? 'FFA પહેલાં બ્રેકઈવન' : 'Break-even before FFA';
  String get detailBreakEvenAfterFfa => isGujarati ? 'FFA પછી બ્રેકઈવન' : 'Break-even after FFA';

  // Settings labels
  String get formulaSettingsTitle => isGujarati ? 'ગણતરી સેટિંગ્સ' : 'Formula settings';
  String get formulaSettingsTab => isGujarati ? 'કાપસી તેલ' : 'Kapci oil';
  String get peanutSettingsTab => isGujarati ? 'મગફળી તેલ' : 'Peanut oil';
  String get peanutSettingsTitle => isGujarati ? 'મગફળી બીજ તેલ સેટિંગ્સ' : 'Peanut seed oil settings';
  String get kapciDiscountSetting => isGujarati ? 'ઘાટી (%)' : 'Ghhati (%)';
  String get extractionDivisorSetting => isGujarati ? 'તેલ ટકાવારી કન્ડીશન' : 'Oil percentage condition';
  String get extractionMultiplierSetting => isGujarati ? 'લેબ રિપોર્ટ ઓઈલ ટકાવારી' : 'Lab report oil percentage';
  String get finalDiscountSetting => isGujarati ? 'અન્ય ખર્ચ' : 'Other expense';
  String get batchMultiplierSetting => isGujarati ? 'બેચ મલ્ટિપ્લાયર' : 'Batch multiplier';
  String get extraExpenseSetting => isGujarati ? 'એક્સ્ટ્રા ખર્ચ' : 'Extra expense';
  String get oilQuantitySetting => isGujarati ? 'તેલ જથ્થો' : 'Oil quantity';
  String get oilLossSetting => isGujarati ? 'તેલ નુકસાન (%)' : 'Oil loss (%)';
  String get cakeQuantitySetting => isGujarati ? 'ખોળ જથ્થો' : 'Cake quantity';
  String get shellQuantitySetting => isGujarati ? '100 કિગ્રા કાપસી દીઠ શેલ જથ્થો' : 'Shell kg per 100kg kapaci';
  String get oilThresholdSetting => isGujarati ? 'તેલ થ્રેશહોલ્ડ' : 'Oil threshold';
  String get oilDivisorSetting => isGujarati ? 'તેલ ભાગાકાર મૂલ્ય' : 'Oil divisor value';
  String get peanutSeedInputKgSetting => isGujarati ? 'બીજ ઇનપુટ (કિગ્રા)' : 'Seed input (kg)';
  String get peanutCakeKgSetting => isGujarati ? 'ખોળ આઉટપુટ (કિગ્રા)' : 'Cake output (kg)';
  String get peanutOilKgSetting => isGujarati ? 'ઓઈલ આઉટપુટ (કિગ્રા)' : 'Oil output (kg)';
  String get peanutShellKgSetting => isGujarati ? 'શેલ આઉટપુટ (કિગ્રા)' : 'Shell output (kg)';
  String get goodPeanutConditionSetting => isGujarati ? 'શરતી સારા દાણા (ગ્રામ)' : 'Condition good peanuts (gm)';
  String get goodPeanutSampleSetting => isGujarati ? 'સેમ્પલ વજન (ગ્રામ)' : 'Sample weight (gm)';
  String get minimumPeanutOilPercentSetting => isGujarati ? 'મિનિમમ ઓઈલ કન્ડીશન (%)' : 'Minimum oil condition (%)';
  String get peanutOilFixPercentSetting => isGujarati ? 'ઓઈલ ફિક્સ (%) પ્રતિ 1%' : 'Oil fix (%) per 1%';
  String get cakeRateDeductionSetting => isGujarati ? 'ખોળ દર કપાત પ્રતિ કિગ્રા' : 'Cake rate deduction per kg';
  String get peanutInterestPercentSetting => isGujarati ? 'ઇન્ટરેસ્ટ / ખર્ચ (%)' : 'Interest / expense (%)';
  String get finalOilMarkupPercentSetting => isGujarati ? 'ફાઇનલ ઓઈલ માર્કઅપ (%)' : 'Final oil markup (%)';
  String get cakeOilProteinTargetSetting => isGujarati ? 'ખોળ ઓઈલ + પ્રોટીન ટાર્ગેટ (%)' : 'Cake oil + protein target (%)';
  String get southIndiaCakeTargetSetting => isGujarati ? 'સાઉથ ઇન્ડિયા ઓઈલ + પ્રોટીન ટાર્ગેટ (%)' : 'South India oil + protein target (%)';
  String get cakeFfaConditionSetting => isGujarati ? 'ખોળ FFA કન્ડીશન (%)' : 'Cake FFA condition (%)';
  String get oilFfaConditionSetting => isGujarati ? 'ઓઈલ FFA કન્ડીશન (%)' : 'Oil FFA condition (%)';
  String get oilFfaDeductionAmountSetting => isGujarati ? 'FFA કપાત રકમ પ્રતિ સ્ટેપ' : 'FFA deduction amount per step';
  String get oilFfaDeductionWeightSetting => isGujarati ? 'FFA કપાત વજન (કિગ્રા)' : 'FFA deduction weight (kg)';
  String get oilFfaDeductionStepSetting => isGujarati ? 'FFA સ્ટેપ (%)' : 'FFA step (%)';
  String get resetSettings => isGujarati ? 'ડિફોલ્ટ પર રીસેટ કરો' : 'Reset to defaults';
  String get restorePreviousSettings => isGujarati ? 'પહેલાંના મૂલ્યો પાછા લાવો' : 'Restore previous values';
  String get saveSettings => isGujarati ? 'સેટિંગ્સ સેવ કરો' : 'Save settings';
}

// Minimal settings/data models used across the app
class KapciSettings {
  final double discountPercent;
  final double oilConditionPercent;
  final double labReportOilPercent;
  final double finalDiscountPercent;
  final double batchMultiplier;
  final double extraExpense;
  final double oilQuantity;
  final double oilSalesLossPercent;
  final double cakeQuantity;
  final double shellKgPer100KgKapaci;

  const KapciSettings({
    this.discountPercent = 0,
    this.oilConditionPercent = 46,
    this.labReportOilPercent = 0,
    this.finalDiscountPercent = 1,
    this.batchMultiplier = 5,
    this.extraExpense = 250,
    this.oilQuantity = 41,
    this.oilSalesLossPercent = 0,
    this.cakeQuantity = 62,
    this.shellKgPer100KgKapaci = 5,
  });
}

CakeSellingSettings _normalizeCakeSellingSettings(CakeSellingSettings cake) {
  final usesLegacyDefaults = cake.localOilProteinTargetPercent == 0 &&
      cake.southIndiaOilProteinTargetPercent == 0 &&
      cake.localFfaConditionPercent == 0;

  if (!usesLegacyDefaults) {
    return cake;
  }

  return CakeSellingSettings(
    rateDeductionPerKg: cake.rateDeductionPerKg,
    finalMarkupPercent: cake.finalMarkupPercent,
    localOilProteinTargetPercent: 50,
    southIndiaOilProteinTargetPercent: 54,
    localFfaConditionPercent: 3,
  );
}

OilSellingSettings _normalizeOilSellingSettings(OilSellingSettings oil) {
  final usesLegacyDefaults = oil.localFfaConditionPercent == 0 &&
      oil.deductionAmountPerStep == 0;

  if (!usesLegacyDefaults) {
    return oil;
  }

  return OilSellingSettings(
    localFfaConditionPercent: 2,
    deductionAmountPerStep: 2,
    deductionWeightKg: oil.deductionWeightKg == 0 ? 1 : oil.deductionWeightKg,
    deductionStepPercent: oil.deductionStepPercent == 0 ? 1 : oil.deductionStepPercent,
  );
}

KapciSettings _normalizeKapciSettings(KapciSettings kapci) {
  final usesLegacyDefaults = kapci.finalDiscountPercent == 0 &&
      kapci.batchMultiplier == 1 &&
      kapci.extraExpense == 0 &&
      kapci.oilQuantity == 1 &&
      kapci.cakeQuantity == 20;

  if (!usesLegacyDefaults) {
    return kapci;
  }

  return KapciSettings(
    discountPercent: kapci.discountPercent,
    oilConditionPercent: kapci.oilConditionPercent,
    labReportOilPercent: kapci.labReportOilPercent,
    finalDiscountPercent: 1,
    batchMultiplier: 5,
    extraExpense: 250,
    oilQuantity: 41,
    oilSalesLossPercent: kapci.oilSalesLossPercent,
    cakeQuantity: 62,
    shellKgPer100KgKapaci: kapci.shellKgPer100KgKapaci,
  );
}

class PeanutProductionSettings {
  final double seedInputKg;
  final double cakeKg;
  final double oilKg;
  final double shellKg;
  final double goodPeanutConditionGm;
  final double goodPeanutSampleGm;
  final double minimumOilPercent;
  final double oilFixPercent;
  final double interestPercent;

  const PeanutProductionSettings({
    this.seedInputKg = 400,
    this.cakeKg = 120,
    this.oilKg = 40,
    this.shellKg = 40,
    this.goodPeanutConditionGm = 200,
    this.goodPeanutSampleGm = 200,
    this.minimumOilPercent = 20,
    this.oilFixPercent = 0,
    this.interestPercent = 0,
  });
}

class CakeSellingSettings {
  final double rateDeductionPerKg;
  final double finalMarkupPercent;
  final double localOilProteinTargetPercent;
  final double southIndiaOilProteinTargetPercent;
  final double localFfaConditionPercent;

  const CakeSellingSettings({
    this.rateDeductionPerKg = 0,
    this.finalMarkupPercent = 0,
    this.localOilProteinTargetPercent = 50,
    this.southIndiaOilProteinTargetPercent = 54,
    this.localFfaConditionPercent = 3,
  });
}

class OilSellingSettings {
  final double localFfaConditionPercent;
  final double deductionAmountPerStep;
  final double deductionWeightKg;
  final double deductionStepPercent;

  const OilSellingSettings({
    this.localFfaConditionPercent = 2,
    this.deductionAmountPerStep = 2,
    this.deductionWeightKg = 1,
    this.deductionStepPercent = 1,
  });
}

class FormulaSettings {
  final KapciSettings kapci;
  final PeanutProductionSettings peanut;
  final CakeSellingSettings cakeSelling;
  final OilSellingSettings oilSelling;

  const FormulaSettings({
    this.kapci = const KapciSettings(),
    this.peanut = const PeanutProductionSettings(),
    this.cakeSelling = const CakeSellingSettings(),
    this.oilSelling = const OilSellingSettings(),
  });

  factory FormulaSettings.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const FormulaSettings();
    final kapciMap = json['kapci'] as Map<String, dynamic>?;
    final peanutMap = json['peanut'] as Map<String, dynamic>?;
    final cakeMap = json['cakeSelling'] as Map<String, dynamic>?;
    final oilMap = json['oilSelling'] as Map<String, dynamic>?;

    KapciSettings kapci = const KapciSettings();
    if (kapciMap != null) {
      kapci = KapciSettings(
        discountPercent: (kapciMap['discountPercent'] as num?)?.toDouble() ?? 0,
        oilConditionPercent: (kapciMap['oilConditionPercent'] as num?)?.toDouble() ?? 46,
        labReportOilPercent: (kapciMap['labReportOilPercent'] as num?)?.toDouble() ?? 0,
        finalDiscountPercent: (kapciMap['finalDiscountPercent'] as num?)?.toDouble() ?? 0,
        batchMultiplier: (kapciMap['batchMultiplier'] as num?)?.toDouble() ?? 1,
        extraExpense: (kapciMap['extraExpense'] as num?)?.toDouble() ?? 0,
        oilQuantity: (kapciMap['oilQuantity'] as num?)?.toDouble() ?? 1,
        oilSalesLossPercent: (kapciMap['oilSalesLossPercent'] as num?)?.toDouble() ?? 0,
        cakeQuantity: (kapciMap['cakeQuantity'] as num?)?.toDouble() ?? 20,
        shellKgPer100KgKapaci: (kapciMap['shellKgPer100KgKapaci'] as num?)?.toDouble() ?? 0,
      );
    }

    PeanutProductionSettings peanut = const PeanutProductionSettings();
    if (peanutMap != null) {
      peanut = PeanutProductionSettings(
        seedInputKg: (peanutMap['seedInputKg'] as num?)?.toDouble() ?? 400,
        cakeKg: (peanutMap['cakeKg'] as num?)?.toDouble() ?? 120,
        oilKg: (peanutMap['oilKg'] as num?)?.toDouble() ?? 40,
        shellKg: (peanutMap['shellKg'] as num?)?.toDouble() ?? 40,
        goodPeanutConditionGm: (peanutMap['goodPeanutConditionGm'] as num?)?.toDouble() ?? 200,
        goodPeanutSampleGm: (peanutMap['goodPeanutSampleGm'] as num?)?.toDouble() ?? 200,
        minimumOilPercent: (peanutMap['minimumOilPercent'] as num?)?.toDouble() ?? 20,
        oilFixPercent: (peanutMap['oilFixPercent'] as num?)?.toDouble() ?? 0,
        interestPercent: (peanutMap['interestPercent'] as num?)?.toDouble() ?? 0,
      );
    }

    CakeSellingSettings cakeSelling = const CakeSellingSettings();
    if (cakeMap != null) {
      cakeSelling = CakeSellingSettings(
        rateDeductionPerKg: (cakeMap['rateDeductionPerKg'] as num?)?.toDouble() ?? 0,
        finalMarkupPercent: (cakeMap['finalMarkupPercent'] as num?)?.toDouble() ?? 0,
        localOilProteinTargetPercent:
            (cakeMap['localOilProteinTargetPercent'] as num?)?.toDouble() ?? 50,
        southIndiaOilProteinTargetPercent:
            (cakeMap['southIndiaOilProteinTargetPercent'] as num?)?.toDouble() ?? 54,
        localFfaConditionPercent:
            (cakeMap['localFfaConditionPercent'] as num?)?.toDouble() ?? 3,
      );
    }

    OilSellingSettings oilSelling = const OilSellingSettings();
    if (oilMap != null) {
      oilSelling = OilSellingSettings(
        localFfaConditionPercent:
            (oilMap['localFfaConditionPercent'] as num?)?.toDouble() ?? 2,
        deductionAmountPerStep:
            (oilMap['deductionAmountPerStep'] as num?)?.toDouble() ?? 2,
        deductionWeightKg: (oilMap['deductionWeightKg'] as num?)?.toDouble() ?? 1,
        deductionStepPercent:
            (oilMap['deductionStepPercent'] as num?)?.toDouble() ?? 1,
      );
    }

    return FormulaSettings(
      kapci: _normalizeKapciSettings(kapci),
      peanut: peanut,
      cakeSelling: _normalizeCakeSellingSettings(cakeSelling),
      oilSelling: _normalizeOilSellingSettings(oilSelling),
    );
  }

  /// Repairs settings saved before defaults were corrected (zeros in storage).
  static FormulaSettings normalizeLoaded(FormulaSettings settings) {
    return FormulaSettings.fromJson(settings.toJson());
  }

  Map<String, dynamic> toJson() => {
        'kapci': {
          'discountPercent': kapci.discountPercent,
          'oilConditionPercent': kapci.oilConditionPercent,
          'labReportOilPercent': kapci.labReportOilPercent,
          'finalDiscountPercent': kapci.finalDiscountPercent,
          'batchMultiplier': kapci.batchMultiplier,
          'extraExpense': kapci.extraExpense,
          'oilQuantity': kapci.oilQuantity,
          'oilSalesLossPercent': kapci.oilSalesLossPercent,
          'cakeQuantity': kapci.cakeQuantity,
          'shellKgPer100KgKapaci': kapci.shellKgPer100KgKapaci,
        },
        'peanut': {
          'seedInputKg': peanut.seedInputKg,
          'cakeKg': peanut.cakeKg,
          'oilKg': peanut.oilKg,
          'shellKg': peanut.shellKg,
          'goodPeanutConditionGm': peanut.goodPeanutConditionGm,
          'goodPeanutSampleGm': peanut.goodPeanutSampleGm,
          'minimumOilPercent': peanut.minimumOilPercent,
          'oilFixPercent': peanut.oilFixPercent,
          'interestPercent': peanut.interestPercent,
        },
        'cakeSelling': {
          'rateDeductionPerKg': cakeSelling.rateDeductionPerKg,
          'finalMarkupPercent': cakeSelling.finalMarkupPercent,
          'localOilProteinTargetPercent': cakeSelling.localOilProteinTargetPercent,
          'southIndiaOilProteinTargetPercent': cakeSelling.southIndiaOilProteinTargetPercent,
          'localFfaConditionPercent': cakeSelling.localFfaConditionPercent,
        },
        'oilSelling': {
          'localFfaConditionPercent': oilSelling.localFfaConditionPercent,
          'deductionAmountPerStep': oilSelling.deductionAmountPerStep,
          'deductionWeightKg': oilSelling.deductionWeightKg,
          'deductionStepPercent': oilSelling.deductionStepPercent,
        }
      };
}

class CalculationResult {
  CalculationResult({
    required this.kapciRate20Kg,
    required this.totalCost,
    required this.totalSales,
    required this.difference,
    required this.saleMode,
    required this.costAfterKapciDiscount,
    required this.costDivExtraction,
    required this.costMulExtraction,
    required this.qualityAdjustedCost,
    required this.correctedOilPercent,
    required this.afterSubtractOnePercent,
    required this.costAtMinimumOilCondition,
    required this.finalRateForBatch,
    required this.shellRecovery,
    required this.cakeCombinedPercent,
    required this.cakeOilProteinDifference,
    required this.ffaDifference,
    required this.creditDebitPercent,
    required this.creditDebitValuePerKg,
    required this.netCakeRate,
    required this.cakeSales,
    required this.oilSalesBeforeFfa,
    required this.oilFfaDifference,
    required this.ffaDeductionPerKg,
    required this.ffaDeductionTotal,
    required this.oilSalesAfterFfa,
  });

  final double kapciRate20Kg;
  final double totalCost;
  final double totalSales;
  final double difference;
  final PeanutSaleMode saleMode;
  final double costAfterKapciDiscount;
  final double costDivExtraction;
  final double costMulExtraction;
  final double qualityAdjustedCost;
  final double correctedOilPercent;
  final double afterSubtractOnePercent;
  final double costAtMinimumOilCondition;
  final double finalRateForBatch;
  final double shellRecovery;
  final double cakeCombinedPercent;
  final double cakeOilProteinDifference;
  final double ffaDifference;
  final double creditDebitPercent;
  final double creditDebitValuePerKg;
  final double netCakeRate;
  final double cakeSales;
  final double oilSalesBeforeFfa;
  final double oilFfaDifference;
  final double ffaDeductionPerKg;
  final double ffaDeductionTotal;
  final double oilSalesAfterFfa;

  static CalculationResult calculate({
    required double kapciRate20Kg,
    required double kapciDiscountPercent,
    required double extractionDivisor,
    required double extractionMultiplier,
    required double oilRatePerKg,
    double? labOilPercent,
    required double cakeRatePerKg,
    double? cakeOilPercent,
    double? cakeProteinPercent,
    double? cakeFfaPercent,
    double? oilFfaPercent,
    required double shellRatePer20Kg,
    required PeanutSaleMode saleMode,
    required FormulaSettings settings,
  }) {
    final costAfterKapciDiscount = kapciRate20Kg * (1 - kapciDiscountPercent / 100);
    final costDivExtraction =
        costAfterKapciDiscount / (extractionDivisor == 0 ? 1 : extractionDivisor);
    final costMulExtraction = costDivExtraction * extractionMultiplier;
    final qualityAdjustedCost = costMulExtraction;
    final correctedOilPercent =
        (labOilPercent ?? settings.kapci.labReportOilPercent);
    final afterSubtractOnePercent = costMulExtraction *
        (1 - settings.kapci.finalDiscountPercent / 100);
    final costAtMinimumOilCondition =
        afterSubtractOnePercent * settings.kapci.batchMultiplier;
    final finalRateForBatch = costAtMinimumOilCondition + settings.kapci.extraExpense;
    final shellRecovery = shellRatePer20Kg / 4.0;
    final totalCost = finalRateForBatch + shellRecovery;

    // If optional cake inputs are missing, use direct user-entered selling rates.
    final bool optionalMissingForCake =
        cakeOilPercent == null || cakeProteinPercent == null || cakeFfaPercent == null;
    final double cakeOilPct = optionalMissingForCake ? 0.0 : cakeOilPercent;
    final double cakeProteinPct = optionalMissingForCake ? 0.0 : cakeProteinPercent;
    final double cakeFfaPct = optionalMissingForCake ? 0.0 : cakeFfaPercent;
    final double cakeCombinedPercent = cakeOilPct + cakeProteinPct;
    final double cakeOilProteinDifference = optionalMissingForCake
        ? 0.0
        : (cakeCombinedPercent - settings.cakeSelling.localOilProteinTargetPercent);
    final double ffaDifference = optionalMissingForCake
        ? 0.0
        : ((saleMode == PeanutSaleMode.local)
            ? (settings.cakeSelling.localFfaConditionPercent - cakeFfaPct)
            : 0.0);
    final double creditDebitPercent =
        optionalMissingForCake ? 0.0 : (cakeOilProteinDifference + ffaDifference);
    // Net cake rate: when optional inputs missing, apply only price deduction and markup (no credit/debit multiplier)
    double netCakeRate;
    double creditDebitValuePerKg = 0.0;
    if (optionalMissingForCake) {
      netCakeRate = cakeRatePerKg;
    } else {
      final adjustedCakeRate =
          (cakeRatePerKg - settings.cakeSelling.rateDeductionPerKg) *
              (1 + settings.cakeSelling.finalMarkupPercent / 100);
      creditDebitValuePerKg = adjustedCakeRate * (creditDebitPercent / 100);
      netCakeRate = adjustedCakeRate + creditDebitValuePerKg;
      netCakeRate = math.max(netCakeRate, 0.0);
    }
    final cakeSales = settings.kapci.cakeQuantity * netCakeRate;

    final bool missingOilFfa = oilFfaPercent == null;
    final oilBaseRate = missingOilFfa
        ? oilRatePerKg
        : oilRatePerKg * (1 + settings.cakeSelling.finalMarkupPercent / 100);
    final oilSalesBeforeFfa = settings.kapci.oilQuantity * oilBaseRate;
    final double oilFfaDifference;
    final double ffaDeductionPerKg;
    if (missingOilFfa) {
      oilFfaDifference = 0.0;
      ffaDeductionPerKg = oilBaseRate * 0.02;
    } else {
      final double oilFfaValue = oilFfaPercent;
      oilFfaDifference = math.max(
        0.0,
        oilFfaValue - settings.oilSelling.localFfaConditionPercent,
      );
      ffaDeductionPerKg =
          (saleMode == PeanutSaleMode.local && oilFfaDifference > 0)
              ? (oilFfaDifference /
                      settings.oilSelling.deductionStepPercent) *
                  (settings.oilSelling.deductionAmountPerStep /
                      settings.oilSelling.deductionWeightKg)
              : 0.0;
    }
    final ffaDeductionTotal = ffaDeductionPerKg * settings.kapci.oilQuantity;
    final oilSalesAfterFfa = oilSalesBeforeFfa - ffaDeductionTotal;

    final totalSales = oilSalesAfterFfa + cakeSales;
    final difference = totalSales - totalCost;

    return CalculationResult(
      kapciRate20Kg: kapciRate20Kg,
      totalCost: totalCost,
      totalSales: totalSales,
      difference: difference,
      saleMode: saleMode,
      costAfterKapciDiscount: costAfterKapciDiscount,
      costDivExtraction: costDivExtraction,
      costMulExtraction: costMulExtraction,
      qualityAdjustedCost: qualityAdjustedCost,
      correctedOilPercent: correctedOilPercent,
      afterSubtractOnePercent: afterSubtractOnePercent,
      costAtMinimumOilCondition: costAtMinimumOilCondition,
      finalRateForBatch: finalRateForBatch,
      shellRecovery: shellRecovery,
      cakeCombinedPercent: cakeCombinedPercent,
      cakeOilProteinDifference: cakeOilProteinDifference,
      ffaDifference: ffaDifference,
      creditDebitPercent: creditDebitPercent,
      creditDebitValuePerKg: creditDebitValuePerKg,
      netCakeRate: netCakeRate,
      cakeSales: cakeSales,
      oilSalesBeforeFfa: oilSalesBeforeFfa,
      oilFfaDifference: oilFfaDifference,
      ffaDeductionPerKg: ffaDeductionPerKg,
      ffaDeductionTotal: ffaDeductionTotal,
      oilSalesAfterFfa: oilSalesAfterFfa,
    );
  }
}

class PeanutOilCalculationResult {
  PeanutOilCalculationResult({
    required this.breakEvenOilRate,
    required this.breakEvenOilRateWithFfa,
    required this.totalRecoverableAmount,
    required this.seedCost,
    required this.qualityAdjustedSeedCost,
    required this.correctedOilPercent,
    required this.costAtMinimumOilCondition,
    required this.baseOilBreakEven,
    required this.ffaDeductionPerKg,
    required this.amountBeforeInterest,
    required this.amountAfterInterest,
    required this.saleMode,
    required this.cakeCombinedPercent,
    required this.cakeOilProteinDifference,
    required this.ffaDifference,
    required this.creditDebitPercent,
    required this.adjustedCakeRate,
    required this.netCakeRate,
    required this.cakeSalesRecovery,
    required this.seedCostPerKg,
  });

  final double breakEvenOilRate;
  final double breakEvenOilRateWithFfa;
  final double totalRecoverableAmount;
  final double seedCost;
  final double qualityAdjustedSeedCost;
  final double correctedOilPercent;
  final double costAtMinimumOilCondition;
  final double baseOilBreakEven;
  final double ffaDeductionPerKg;
  final double amountBeforeInterest;
  final double amountAfterInterest;
  final PeanutSaleMode saleMode;
  final double cakeCombinedPercent;
  final double cakeOilProteinDifference;
  final double ffaDifference;
  final double creditDebitPercent;
  final double adjustedCakeRate;
  final double netCakeRate;
  final double cakeSalesRecovery;
  final double seedCostPerKg;

  String saleModeLabel(AppText text) => saleMode == PeanutSaleMode.local ? text.localSaleMode : text.southIndiaSaleMode;

  static PeanutOilCalculationResult calculate({
    required double seedPricePerKg,
    required double actualGoodPeanutGm,
    required double labOilPercent,
    double? cakeRatePerKg,
    double? cakeOilPercent,
    double? cakeProteinPercent,
    double? cakeFfaPercent,
    double? oilFfaPercent,
    required PeanutSaleMode saleMode,
    required FormulaSettings settings,
  }) {
    final seedInputKg = settings.peanut.seedInputKg;
    final seedCost = seedPricePerKg * seedInputKg;
    final qualityAdjustedSeedCost = seedCost * (actualGoodPeanutGm / settings.peanut.goodPeanutConditionGm);
    final correctedOilPercent = labOilPercent;
    final costAtMinimumOilCondition = qualityAdjustedSeedCost; // simplified
    final baseOilBreakEven = seedCost / (settings.peanut.oilKg == 0 ? 1 : settings.peanut.oilKg);
    final bool optionalMissingPeanut = cakeRatePerKg == null || cakeOilPercent == null || cakeProteinPercent == null || cakeFfaPercent == null || oilFfaPercent == null;
    final double oilFfaValueRawPeanut = oilFfaPercent ?? settings.oilSelling.localFfaConditionPercent;
    final double oilFfaValuePeanut = oilFfaValueRawPeanut + (optionalMissingPeanut ? -2.0 : 0.0);
    final ffaDeductionPerKg = oilFfaValuePeanut > settings.oilSelling.localFfaConditionPercent
      ? ((oilFfaValuePeanut - settings.oilSelling.localFfaConditionPercent) / settings.oilSelling.deductionStepPercent) * (settings.oilSelling.deductionAmountPerStep / settings.oilSelling.deductionWeightKg)
      : 0.0;
    
    final breakEvenOilRate = baseOilBreakEven;
    final breakEvenOilRateWithFfa = baseOilBreakEven + ffaDeductionPerKg;
    final totalRecoverableAmount = breakEvenOilRate * settings.peanut.oilKg;

    // If optional peanut inputs are missing, disable cake-related adjustments
    final bool optionalMissingPeanutLocal = cakeRatePerKg == null || cakeOilPercent == null || cakeProteinPercent == null || cakeFfaPercent == null;
    final double cakeOilPct = optionalMissingPeanutLocal ? 0.0 : cakeOilPercent;
    final double cakeProteinPct = optionalMissingPeanutLocal ? 0.0 : cakeProteinPercent;
    final double cakeCombinedPercent = cakeOilPct + cakeProteinPct;
    final double cakeOilProteinDifference = optionalMissingPeanutLocal ? 0.0 : (cakeCombinedPercent - settings.cakeSelling.localOilProteinTargetPercent);
    final double ffaDifference = optionalMissingPeanutLocal ? 0.0 : ((saleMode == PeanutSaleMode.local) ? (settings.cakeSelling.localFfaConditionPercent - cakeFfaPercent) : 0.0);
    double creditDebitPercent = optionalMissingPeanutLocal ? 0.0 : (cakeOilProteinDifference + ffaDifference);
    final adjustedCakeRate = (cakeRatePerKg ?? 0.0) - settings.cakeSelling.rateDeductionPerKg;
    double netCakeRate;
    if (optionalMissingPeanutLocal) {
      netCakeRate = adjustedCakeRate * (1 + settings.cakeSelling.finalMarkupPercent / 100);
    } else {
      netCakeRate = adjustedCakeRate * (1 + settings.cakeSelling.finalMarkupPercent / 100) * (1 + creditDebitPercent / 100);
      netCakeRate = math.max(netCakeRate, 0.0);
    }
    final cakeSalesRecovery = netCakeRate * settings.peanut.cakeKg;
    final amountBeforeInterest = seedCost;
    final amountAfterInterest = seedCost * (1 + settings.peanut.interestPercent / 100);

    return PeanutOilCalculationResult(
      breakEvenOilRate: breakEvenOilRate,
      breakEvenOilRateWithFfa: breakEvenOilRateWithFfa,
      totalRecoverableAmount: totalRecoverableAmount,
      seedCost: seedCost,
      qualityAdjustedSeedCost: qualityAdjustedSeedCost,
      correctedOilPercent: correctedOilPercent,
      costAtMinimumOilCondition: costAtMinimumOilCondition,
      baseOilBreakEven: baseOilBreakEven,
      ffaDeductionPerKg: ffaDeductionPerKg,
      amountBeforeInterest: amountBeforeInterest,
      amountAfterInterest: amountAfterInterest,
      saleMode: saleMode,
      cakeCombinedPercent: cakeCombinedPercent,
      cakeOilProteinDifference: cakeOilProteinDifference,
      ffaDifference: ffaDifference,
      creditDebitPercent: creditDebitPercent,
      adjustedCakeRate: adjustedCakeRate,
      netCakeRate: netCakeRate,
      cakeSalesRecovery: cakeSalesRecovery,
      seedCostPerKg: seedPricePerKg,
    );
  }
}

class HistoryEntry {
  const HistoryEntry({
    required this.product,
    required this.createdAtIso,
    required this.input,
    required this.summary,
  });

  final String product;
  final String createdAtIso;
  final Map<String, double> input;
  final Map<String, double> summary;

  factory HistoryEntry.fromJson(Map<String, dynamic> json) {
    Map<String, double> convertMap(dynamic raw) {
      final map = raw as Map<String, dynamic>? ?? {};
      return map.map((key, value) => MapEntry(key, (value as num).toDouble()));
    }

    return HistoryEntry(
      product: json['product'] as String? ?? 'Oil',
      createdAtIso: json['createdAtIso'] as String? ?? DateTime.now().toIso8601String(),
      input: convertMap(json['input']),
      summary: convertMap(json['summary']),
    );
  }

  Map<String, dynamic> toJson() => {
        'product': product,
        'createdAtIso': createdAtIso,
        'input': input,
        'summary': summary,
      };

  String get createdAtLocal {
    final date = DateTime.tryParse(createdAtIso)?.toLocal();
    if (date == null) return createdAtIso;
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

extension CurrencyFormatting on num {
  String toCurrency() => toStringAsFixed(2);
}

// Small UI helpers used across pages
class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.controller,
    required this.label,
    required this.helper,
  });

  final TextEditingController controller;
  final String label;
  final String helper;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: kAppTextDark,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: kAppTextDark,
                  fontWeight: FontWeight.w700,
                ),
            decoration: InputDecoration(
              hintText: '0',
              hintStyle: const TextStyle(
                color: kAppTextMuted,
                fontWeight: FontWeight.w500,
              ),
              filled: true,
              fillColor: kAppCream,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 18,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: kAppBorder, width: 1.4),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: kAppGreenSoft, width: 2),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            helper,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: kAppTextMuted,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.child, this.dark = false});
  final Widget child;
  final bool dark;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF244B37) : kAppCream,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: dark ? const Color(0xFF315D47) : kAppBorder,
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? 0.18 : 0.06),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.label, required this.value, this.backgroundColor});
  final String label;
  final String value;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        color: backgroundColor ?? kAppCream,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: kAppTextMuted,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: kAppTextDark,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class MessageCard extends StatelessWidget {
  const MessageCard({super.key, required this.title, required this.body, required this.backgroundColor, required this.titleColor, required this.bodyColor});
  final String title;
  final String body;
  final Color backgroundColor;
  final Color titleColor;
  final Color bodyColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(color: titleColor, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(body, style: TextStyle(color: bodyColor, height: 1.4)),
        ],
      ),
    );
  }
}

class BreakdownRow extends StatelessWidget {
  const BreakdownRow({super.key, required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFFF3F1E8),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const SizedBox(width: 18),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}
