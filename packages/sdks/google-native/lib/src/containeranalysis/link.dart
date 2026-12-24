// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'by_products.dart';
import 'environment.dart';
import 'grafeas_v1beta1_intoto_artifact.dart';

/// This corresponds to an in-toto link.
class const Link({
  /// ByProducts are data generated as part of a software supply chain step, but are not the actual result of the step.
  final pulumi.Input<ByProducts?>? byproducts,

  /// This field contains the full command executed for the step. This can also be empty if links are generated for operations that aren't directly mapped to a specific command. Each term in the command is an independent string in the list. An example of a command in the in-toto metadata field is: "command": ["git", "clone", "https://github.com/in-toto/demo-project.git"]
  final pulumi.Input<List<String>?>? command,

  /// This is a field that can be used to capture information about the environment. It is suggested for this field to contain information that details environment variables, filesystem information, and the present working directory. The recommended structure of this field is: "environment": { "custom_values": { "variables": "", "filesystem": "", "workdir": "", "": "..." } }
  final pulumi.Input<Environment?>? environment,

  /// Materials are the supply chain artifacts that go into the step and are used for the operation performed. The key of the map is the path of the artifact and the structure contains the recorded hash information. An example is: "materials": [ { "resource_uri": "foo/bar", "hashes": { "sha256": "ebebf...", : } } ]
  final pulumi.Input<List<GrafeasV1beta1IntotoArtifact>?>? materials,

  /// Products are the supply chain artifacts generated as a result of the step. The structure is identical to that of materials.
  final pulumi.Input<List<GrafeasV1beta1IntotoArtifact>?>? products,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byproducts':
          ?pulumi.Input.mapOptionalInputValue<ByProducts, Map<String, dynamic>>(
            byproducts,
            (value) => value.toMap(),
          ),
      'command': ?command,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            Environment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'materials':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrafeasV1beta1IntotoArtifact>,
            List<Map<String, dynamic>>
          >(
            materials,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'products':
          ?pulumi.Input.mapOptionalInputValue<
            List<GrafeasV1beta1IntotoArtifact>,
            List<Map<String, dynamic>>
          >(
            products,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byproducts: pulumi.decodeOptionalObjectInput(
        map['byproducts'],
        ByProducts.fromMap,
      ),
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        Environment.fromMap,
      ),
      materials: pulumi.decodeOptionalInput(
        map['materials'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoArtifact.fromMap,
        ),
      ),
      products: pulumi.decodeOptionalInput(
        map['products'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoArtifact.fromMap,
        ),
      ),
    );
  }
}
