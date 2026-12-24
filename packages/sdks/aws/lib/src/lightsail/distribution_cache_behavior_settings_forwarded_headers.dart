// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionCacheBehaviorSettingsForwardedHeaders({
  /// Specific headers to forward to your distribution's origin.
  final pulumi.Input<List<String>?>? headersAllowLists,

  /// Headers that you want your distribution to forward to your origin and base caching on. Valid values: `default`, `allow-list`, `all`.
  final pulumi.Input<String?>? option,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headersAllowLists': ?headersAllowLists,
      'option': ?option,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headersAllowLists: pulumi.decodeOptionalInput(
        map['headersAllowLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      option: pulumi.decodeOptionalInput(map['option'], pulumi.decodeString),
    );
  }
}
