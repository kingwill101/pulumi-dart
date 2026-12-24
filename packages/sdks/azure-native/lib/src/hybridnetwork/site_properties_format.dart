import 'package:pulumi/pulumi.dart' as pulumi;

/// Site properties.
class const SitePropertiesFormat({
  /// List of NFVIs
  final pulumi.Input<List<dynamic>?>? nfvis,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nfvis': ?nfvis};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nfvis: pulumi.decodeOptionalInput(
        map['nfvis'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
