// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Legal agreement for a top level domain.
class const TldLegalAgreementResponse({
  /// Unique identifier for the agreement.
  required final pulumi.Input<String> agreementKey,

  /// Agreement details.
  required final pulumi.Input<String> content,

  /// Agreement title.
  required final pulumi.Input<String> title,

  /// URL where a copy of the agreement details is hosted.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementKey': agreementKey,
      'content': content,
      'title': title,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementKey: pulumi.decodeInput(
        map['agreementKey'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
