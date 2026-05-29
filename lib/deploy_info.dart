import 'package:flutter/foundation.dart';

import 'deploy_info_stub.dart'
    if (dart.library.html) 'deploy_info_web.dart' as deploy_info_impl;

class DeployInfo {
  const DeployInfo({
    required this.deployId,
    required this.deployedAtIst,
    required this.appVersion,
  });

  final String deployId;
  final String deployedAtIst;
  final String appVersion;

  factory DeployInfo.fromJson(Map<String, dynamic> json) {
    final version = json['version']?.toString() ?? '1.0.0';
    final buildNumber = json['build_number']?.toString() ?? '1';
    return DeployInfo(
      deployId: json['deploy_id']?.toString() ?? '$version+$buildNumber',
      deployedAtIst: json['deployed_at_ist']?.toString() ?? '—',
      appVersion: '$version ($buildNumber)',
    );
  }
}

Future<DeployInfo?> fetchLatestDeployInfo() {
  if (!kIsWeb) {
    return Future.value(null);
  }
  return deploy_info_impl.fetchLatestDeployInfo();
}

String? readRunningDeployId() {
  if (!kIsWeb) {
    return null;
  }
  return deploy_info_impl.readRunningDeployId();
}

void reloadForLatestDeploy(String deployId) {
  if (!kIsWeb) {
    return;
  }
  deploy_info_impl.reloadForLatestDeploy(deployId);
}
