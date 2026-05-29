/// Compiled into each web release so the running app can be verified.
class AppBuildInfo {
  const AppBuildInfo._();

  static const deployId = String.fromEnvironment(
    'APP_DEPLOY_ID',
    defaultValue: '',
  );

  static const deployedAtIst = String.fromEnvironment(
    'APP_DEPLOYED_AT_IST',
    defaultValue: '',
  );

  static bool get isEmbedded => deployId.isNotEmpty;
}
