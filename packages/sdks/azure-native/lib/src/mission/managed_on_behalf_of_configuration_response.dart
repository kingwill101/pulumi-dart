// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mobo_broker_resource_response.dart';

/// Managed-On-Behalf-Of configuration properties. This configuration exists for the resources where a resource provider manages those resources on behalf of the resource owner.
class const ManagedOnBehalfOfConfigurationResponse({
  /// Managed-On-Behalf-Of broker resources
  final pulumi.Input<List<MoboBrokerResourceResponse>?>? moboBrokerResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moboBrokerResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<MoboBrokerResourceResponse>,
            List<Map<String, dynamic>>
          >(
            moboBrokerResources,
            (value) =>
                pulumi.Input.encodeList<
                  MoboBrokerResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moboBrokerResources: pulumi.decodeOptionalInput(
        map['moboBrokerResources'],
        (value) =>
            pulumi.decodeObjectList(value, MoboBrokerResourceResponse.fromMap),
      ),
    );
  }
}
