// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainFeaturesTcg({
  /// Configures the Trusted Boot (TB) cache settings for TCG to manage trusted boot processes.
  final pulumi.Input<double?>? tbCache,

  /// Specifies the unit of the TB cache size set for TCG configurations.
  final pulumi.Input<String?>? tbCacheUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tbCache': ?tbCache, 'tbCacheUnit': ?tbCacheUnit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tbCache: pulumi.decodeOptionalInput(map['tbCache'], pulumi.decodeNumber),
      tbCacheUnit: pulumi.decodeOptionalInput(
        map['tbCacheUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
