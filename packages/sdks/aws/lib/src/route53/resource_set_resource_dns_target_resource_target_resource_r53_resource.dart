// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceSetResourceDnsTargetResourceTargetResourceR53Resource({
  /// Domain name that is targeted.
  final pulumi.Input<String?>? domainName,

  /// Resource record set ID that is targeted.
  final pulumi.Input<String?>? recordSetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'recordSetId': ?recordSetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      recordSetId: pulumi.decodeOptionalInput(
        map['recordSetId'],
        pulumi.decodeString,
      ),
    );
  }
}
