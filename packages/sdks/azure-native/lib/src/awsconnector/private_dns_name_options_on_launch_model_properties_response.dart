// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of PrivateDnsNameOptionsOnLaunchModelProperties
class const PrivateDnsNameOptionsOnLaunchModelPropertiesResponse({
  /// Property enableResourceNameDnsAAAARecord
  final pulumi.Input<bool?>? enableResourceNameDnsAAAARecord,

  /// Property enableResourceNameDnsARecord
  final pulumi.Input<bool?>? enableResourceNameDnsARecord,

  /// Property hostnameType
  final pulumi.Input<String?>? hostnameType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableResourceNameDnsAAAARecord': ?enableResourceNameDnsAAAARecord,
      'enableResourceNameDnsARecord': ?enableResourceNameDnsARecord,
      'hostnameType': ?hostnameType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableResourceNameDnsAAAARecord: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsAAAARecord'],
        pulumi.decodeBool,
      ),
      enableResourceNameDnsARecord: pulumi.decodeOptionalInput(
        map['enableResourceNameDnsARecord'],
        pulumi.decodeBool,
      ),
      hostnameType: pulumi.decodeOptionalInput(
        map['hostnameType'],
        pulumi.decodeString,
      ),
    );
  }
}
