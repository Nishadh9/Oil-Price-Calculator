import 'dart:convert';
import 'dart:html' as html;

import 'deploy_info.dart';

Future<DeployInfo?> fetchLatestDeployInfo() async {
  try {
    final cacheBust = DateTime.now().millisecondsSinceEpoch;
    final request = await html.HttpRequest.request(
      '/version.json?_=$cacheBust',
      method: 'GET',
      requestHeaders: const {
        'Cache-Control': 'no-cache',
        'Pragma': 'no-cache',
      },
    );

    final body = request.responseText;
    if (body == null || body.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(body);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }

    return DeployInfo.fromJson(decoded);
  } catch (_) {
    return null;
  }
}

String? readRunningDeployId() {
  try {
    final meta = html.document.querySelector('meta[name="oil-pnl-deploy-id"]');
    final embedded = meta?.getAttribute('content');
    if (embedded != null && embedded.isNotEmpty) {
      return embedded;
    }

    return html.window.localStorage['oil_pnl_deploy_id'];
  } catch (_) {
    return null;
  }
}

void reloadForLatestDeploy(String deployId) {
  final uri = Uri.parse(html.window.location.href);
  final updated = uri.replace(
    queryParameters: {
      ...uri.queryParameters,
      'd': deployId,
    },
  );
  html.window.location.replace(updated.toString());
}
