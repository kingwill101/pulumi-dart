// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersResultSubdomain({
  /// Whether the *.workers.dev subdomain is enabled for the Worker.
  required final pulumi.Input<bool> enabled,

  /// Prepend a version or preview prefix to this host suffix to form the *.workers.dev [preview URL](https://developers.cloudflare.com/workers/configuration/previews/) the Worker would serve on once previews are enabled, e.g. `https://&lt;prefix&gt;-my-worker.my-subdomain.workers.dev`. Present whenever the account owns a workers.dev subdomain, regardless of whether `previewsEnabled` is true, so presence does not imply preview URLs are currently live. Absent only when the account owns no workers.dev subdomain.
  required final pulumi.Input<String> previewUrlSuffix,

  /// Whether [preview URLs](https://developers.cloudflare.com/workers/configuration/previews/) are enabled for the Worker.
  required final pulumi.Input<bool> previewsEnabled,

  /// The address the Worker would serve on once its *.workers.dev subdomain is enabled. Present whenever the account owns a workers.dev subdomain, regardless of whether `enabled` is true, so presence does not imply the Worker is currently live at this URL. Absent only when the account owns no workers.dev subdomain.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'previewUrlSuffix': previewUrlSuffix,
      'previewsEnabled': previewsEnabled,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      previewUrlSuffix: pulumi.decodeInput(
        map['previewUrlSuffix'],
        pulumi.decodeString,
      ),
      previewsEnabled: pulumi.decodeInput(
        map['previewsEnabled'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
