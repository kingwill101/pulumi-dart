// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'eip_domain_name_timeouts.dart';

/// Input properties used for looking up and filtering EipDomainName resources.
class const EipDomainNameState({
  /// The allocation ID.
  final pulumi.Input<String?>? allocationId,

  /// The domain name to modify for the IP address.
  final pulumi.Input<String?>? domainName,

  /// The DNS pointer (PTR) record for the IP address.
  final pulumi.Input<String?>? ptrRecord,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<EipDomainNameTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationId': ?allocationId,
      'domainName': ?domainName,
      'ptrRecord': ?ptrRecord,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EipDomainNameTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationId: pulumi.decodeOptionalInput(
        map['allocationId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      ptrRecord: pulumi.decodeOptionalInput(
        map['ptrRecord'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EipDomainNameTimeouts.fromMap,
      ),
    );
  }
}
