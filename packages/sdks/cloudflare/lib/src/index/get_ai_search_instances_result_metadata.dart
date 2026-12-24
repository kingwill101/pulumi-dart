// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_metadata_created_from_emdash_plugin.dart';

class const GetAiSearchInstancesResultMetadata({
  required final pulumi.Input<bool> createdFromAisearchWizard,
  required final pulumi.Input<
    GetAiSearchInstancesResultMetadataCreatedFromEmdashPlugin
  >
  createdFromEmdashPlugin,
  required final pulumi.Input<String> workerDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdFromAisearchWizard': createdFromAisearchWizard,
      'createdFromEmdashPlugin':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultMetadataCreatedFromEmdashPlugin,
            Map<String, dynamic>
          >(createdFromEmdashPlugin, (value) => value.toMap()),
      'workerDomain': workerDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdFromAisearchWizard: pulumi.decodeInput(
        map['createdFromAisearchWizard'],
        pulumi.decodeBool,
      ),
      createdFromEmdashPlugin: pulumi.decodeObjectInput(
        map['createdFromEmdashPlugin'],
        GetAiSearchInstancesResultMetadataCreatedFromEmdashPlugin.fromMap,
      ),
      workerDomain: pulumi.decodeInput(
        map['workerDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
