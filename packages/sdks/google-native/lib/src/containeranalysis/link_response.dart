// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'by_products_response.dart';
import 'environment_response.dart';
import 'grafeas_v1beta1_intoto_artifact_response.dart';

/// This corresponds to an in-toto link.
class const LinkResponse({
  /// ByProducts are data generated as part of a software supply chain step, but are not the actual result of the step.
  required final pulumi.Input<ByProductsResponse> byproducts,

  /// This field contains the full command executed for the step. This can also be empty if links are generated for operations that aren't directly mapped to a specific command. Each term in the command is an independent string in the list. An example of a command in the in-toto metadata field is: "command": ["git", "clone", "https://github.com/in-toto/demo-project.git"]
  required final pulumi.Input<List<String>> command,

  /// This is a field that can be used to capture information about the environment. It is suggested for this field to contain information that details environment variables, filesystem information, and the present working directory. The recommended structure of this field is: "environment": { "custom_values": { "variables": "", "filesystem": "", "workdir": "", "": "..." } }
  required final pulumi.Input<EnvironmentResponse> environment,

  /// Materials are the supply chain artifacts that go into the step and are used for the operation performed. The key of the map is the path of the artifact and the structure contains the recorded hash information. An example is: "materials": [ { "resource_uri": "foo/bar", "hashes": { "sha256": "ebebf...", : } } ]
  required final pulumi.Input<List<GrafeasV1beta1IntotoArtifactResponse>>
  materials,

  /// Products are the supply chain artifacts generated as a result of the step. The structure is identical to that of materials.
  required final pulumi.Input<List<GrafeasV1beta1IntotoArtifactResponse>>
  products,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byproducts':
          pulumi.Input.mapInputValue<ByProductsResponse, Map<String, dynamic>>(
            byproducts,
            (value) => value.toMap(),
          ),
      'command': command,
      'environment':
          pulumi.Input.mapInputValue<EnvironmentResponse, Map<String, dynamic>>(
            environment,
            (value) => value.toMap(),
          ),
      'materials':
          pulumi.Input.mapInputValue<
            List<GrafeasV1beta1IntotoArtifactResponse>,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoArtifactResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'products':
          pulumi.Input.mapInputValue<
            List<GrafeasV1beta1IntotoArtifactResponse>,
            List<Map<String, dynamic>>
          >(
            products,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoArtifactResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byproducts: pulumi.decodeObjectInput(
        map['byproducts'],
        ByProductsResponse.fromMap,
      ),
      command: pulumi.decodeInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeObjectInput(
        map['environment'],
        EnvironmentResponse.fromMap,
      ),
      materials: pulumi.decodeInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoArtifactResponse.fromMap,
        ),
      ),
      products: pulumi.decodeInput(
        map['products'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoArtifactResponse.fromMap,
        ),
      ),
    );
  }
}
