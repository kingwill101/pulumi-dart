// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_metadata_created_from_emdash_plugin.dart';

class const AiSearchInstanceMetadata({
  final pulumi.Input<bool?>? createdFromAisearchWizard,
  final pulumi.Input<AiSearchInstanceMetadataCreatedFromEmdashPlugin?>?
  createdFromEmdashPlugin,
  final pulumi.Input<String?>? workerDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdFromAisearchWizard': ?createdFromAisearchWizard,
      'createdFromEmdashPlugin':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceMetadataCreatedFromEmdashPlugin,
            Map<String, dynamic>
          >(createdFromEmdashPlugin, (value) => value.toMap()),
      'workerDomain': ?workerDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdFromAisearchWizard: pulumi.decodeOptionalInput(
        map['createdFromAisearchWizard'],
        pulumi.decodeBool,
      ),
      createdFromEmdashPlugin: pulumi.decodeOptionalObjectInput(
        map['createdFromEmdashPlugin'],
        AiSearchInstanceMetadataCreatedFromEmdashPlugin.fromMap,
      ),
      workerDomain: pulumi.decodeOptionalInput(
        map['workerDomain'],
        pulumi.decodeString,
      ),
    );
  }
}
