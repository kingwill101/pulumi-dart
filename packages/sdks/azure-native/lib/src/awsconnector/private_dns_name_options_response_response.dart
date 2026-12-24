// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hostname_type_enum_value_response.dart';

/// Definition of PrivateDnsNameOptionsResponse
class const PrivateDnsNameOptionsResponseResponse({
  /// &lt;p&gt;Indicates whether to respond to DNS queries for instance hostnames with DNS AAAA records.&lt;/p&gt;
  final pulumi.Input<bool?>? enableResourceNameDnsAAAARecord,

  /// &lt;p&gt;Indicates whether to respond to DNS queries for instance hostnames with DNS A records.&lt;/p&gt;
  final pulumi.Input<bool?>? enableResourceNameDnsARecord,

  /// &lt;p&gt;The type of hostname to assign to an instance.&lt;/p&gt;
  final pulumi.Input<HostnameTypeEnumValueResponse?>? hostnameType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableResourceNameDnsAAAARecord': ?enableResourceNameDnsAAAARecord,
      'enableResourceNameDnsARecord': ?enableResourceNameDnsARecord,
      'hostnameType':
          ?pulumi.Input.mapOptionalInputValue<
            HostnameTypeEnumValueResponse,
            Map<String, dynamic>
          >(hostnameType, (value) => value.toMap()),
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
      hostnameType: pulumi.decodeOptionalObjectInput(
        map['hostnameType'],
        HostnameTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
