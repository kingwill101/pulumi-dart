// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Enrichment resources.
class const EnrichmentState({
  /// The list of endpoints which will be enriched.
  final pulumi.Input<List<String>?>? endpointNames,

  /// The IoTHub name of the enrichment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? iothubName,

  /// The key of the enrichment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? key,

  /// The name of the resource group under which the IoTHub resource is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The value of the enrichment. Value can be any static string, the name of the IoT hub sending the message (use `$iothubname`) or information from the device twin (ex: `$twin.tags.latitude`)
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointNames': ?endpointNames,
      'iothubName': ?iothubName,
      'key': ?key,
      'resourceGroupName': ?resourceGroupName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointNames: pulumi.decodeOptionalInput(
        map['endpointNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      iothubName: pulumi.decodeOptionalInput(
        map['iothubName'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
