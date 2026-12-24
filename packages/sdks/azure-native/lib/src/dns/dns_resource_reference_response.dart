// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Represents a single Azure resource and its referencing DNS records.
class const DnsResourceReferenceResponse({
  /// A list of dns Records
  final pulumi.Input<List<SubResourceResponse>?>? dnsResources,

  /// A reference to an azure resource from where the dns resource value is taken.
  final pulumi.Input<SubResourceResponse?>? targetResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            dnsResources,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetResource':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(targetResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsResources: pulumi.decodeOptionalInput(
        map['dnsResources'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      targetResource: pulumi.decodeOptionalObjectInput(
        map['targetResource'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
