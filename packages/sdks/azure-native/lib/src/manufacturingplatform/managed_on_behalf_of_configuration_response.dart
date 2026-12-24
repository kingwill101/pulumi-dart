// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mobo_broker_resource_response.dart';

/// Configuration of the managed on behalf of resource.
class const ManagedOnBehalfOfConfigurationResponse({
  /// Associated MoboBrokerResources.
  required final pulumi.Input<List<MoboBrokerResourceResponse>>
  moboBrokerResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moboBrokerResources':
          pulumi.Input.mapInputValue<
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
      moboBrokerResources: pulumi.decodeInput(
        map['moboBrokerResources'],
        (value) =>
            pulumi.decodeObjectList(value, MoboBrokerResourceResponse.fromMap),
      ),
    );
  }
}
