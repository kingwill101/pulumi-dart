// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplatePrivateDnsNameOption({
  required final pulumi.Input<bool> enableResourceNameDnsARecord,
  required final pulumi.Input<bool> enableResourceNameDnsAaaaRecord,
  required final pulumi.Input<String> hostnameType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableResourceNameDnsARecord': enableResourceNameDnsARecord,
      'enableResourceNameDnsAaaaRecord': enableResourceNameDnsAaaaRecord,
      'hostnameType': hostnameType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableResourceNameDnsARecord: pulumi.decodeInput(
        map['enableResourceNameDnsARecord'],
        pulumi.decodeBool,
      ),
      enableResourceNameDnsAaaaRecord: pulumi.decodeInput(
        map['enableResourceNameDnsAaaaRecord'],
        pulumi.decodeBool,
      ),
      hostnameType: pulumi.decodeInput(
        map['hostnameType'],
        pulumi.decodeString,
      ),
    );
  }
}
