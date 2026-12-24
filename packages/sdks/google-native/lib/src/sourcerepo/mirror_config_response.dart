// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration to automatically mirror a repository from another hosting service, for example GitHub or Bitbucket.
class const MirrorConfigResponse({
  /// ID of the SSH deploy key at the other hosting service. Removing this key from the other service would deauthorize Google Cloud Source Repositories from mirroring.
  required final pulumi.Input<String> deployKeyId,

  /// URL of the main repository at the other hosting service.
  required final pulumi.Input<String> url,

  /// ID of the webhook listening to updates to trigger mirroring. Removing this webhook from the other hosting service will stop Google Cloud Source Repositories from receiving notifications, and thereby disabling mirroring.
  required final pulumi.Input<String> webhookId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployKeyId': deployKeyId,
      'url': url,
      'webhookId': webhookId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployKeyId: pulumi.decodeInput(map['deployKeyId'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      webhookId: pulumi.decodeInput(map['webhookId'], pulumi.decodeString),
    );
  }
}
