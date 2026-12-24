// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for any related URL information.
class const RelatedUrlResponseContaineranalysisV1beta1({
  /// Label to describe usage of the URL.
  required final pulumi.Input<String> label,

  /// Specific URL associated with the resource.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
