// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOrderableDbInstance.
class const GetOrderableDbInstanceResult({
  /// Availability zones where the instance is available.
  final List<String>? availabilityZones,
  final String? engine,
  final String? engineVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceClass,
  final String? licenseModel,
  final List<String>? preferredInstanceClasses,
  final String? region,
  final bool? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZones': ?availabilityZones,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'id': ?id,
      'instanceClass': ?instanceClass,
      'licenseModel': ?licenseModel,
      'preferredInstanceClasses': ?preferredInstanceClasses,
      'region': ?region,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceClass: pulumi.decodeOptional(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptional(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      preferredInstanceClasses: pulumi.decodeOptional(
        map['preferredInstanceClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      vpc: pulumi.decodeOptional(map['vpc'], pulumi.decodeBool),
    );
  }
}
