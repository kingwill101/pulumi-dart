// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Actions on Google action to open a given url.
class const GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardBrowseCarouselCardItemOpenUrlActionResponse({
  /// URL
  required final pulumi.Input<String> url,

  /// Optional. Specifies the type of viewer that is used when opening the URL. Defaults to opening via web browser.
  required final pulumi.Input<String> urlTypeHint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'url': url, 'urlTypeHint': urlTypeHint};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
      urlTypeHint: pulumi.decodeInput(map['urlTypeHint'], pulumi.decodeString),
    );
  }
}
