// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderIgnoreTags({
  /// Resource tag key prefixes to ignore across all resources. Can also be configured with the TF_AWS_IGNORE_TAGS_KEY_PREFIXES environment variable.
  final pulumi.Input<List<String>?>? keyPrefixes,

  /// Resource tag keys to ignore across all resources. Can also be configured with the TF_AWS_IGNORE_TAGS_KEYS environment variable.
  final pulumi.Input<List<String>?>? keys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyPrefixes': ?keyPrefixes, 'keys': ?keys};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyPrefixes: pulumi.decodeOptionalInput(
        map['keyPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keys: pulumi.decodeOptionalInput(
        map['keys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
