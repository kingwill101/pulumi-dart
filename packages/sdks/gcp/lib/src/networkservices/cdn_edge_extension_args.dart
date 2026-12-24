// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cdn_edge_extension_extension_chain.dart';
import 'cdn_edge_extension_target.dart';

/// {@template pulumi_networkservices_cdn_edge_extension_cdn_edge_extension_args_doc}
/// The set of arguments for CdnEdgeExtension.
/// {@endtemplate}
/// {@macro pulumi_networkservices_cdn_edge_extension_cdn_edge_extension_args_doc}
class const CdnEdgeExtensionArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A human-readable description of the resource.
  final pulumi.Input<String?>? description,

  /// A set of ordered extension chains that contain the match conditions and extensions to execute.
  /// Match conditions for each extension chain are evaluated in sequence for a given request.
  /// The first extension chain that has a condition that matches the request is executed.
  /// Any subsequent extension chains do not execute. Limited to 5 extension chains per resource.
  /// Structure is documented below.
  required final pulumi.Input<List<CdnEdgeExtensionExtensionChain>>
  extensionChains,

  /// Set of labels associated with the CdnEdgeExtension resource.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the CDN edge extension.
  required final pulumi.Input<String> location,

  /// Name of the CdnEdgeExtension resource in the following format: projects/{project}/locations/{location}/cdnEdgeExtensions/{cdn_edge_extension}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Specifies the set of targets to which CdnEdgeExtension should be applied to.
  /// Structure is documented below.
  required final pulumi.Input<CdnEdgeExtensionTarget> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'extensionChains':
          pulumi.Input.mapInputValue<
            List<CdnEdgeExtensionExtensionChain>,
            List<Map<String, dynamic>>
          >(
            extensionChains,
            (value) =>
                pulumi.Input.encodeList<
                  CdnEdgeExtensionExtensionChain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': location,
      'name': ?name,
      'project': ?project,
      'target':
          pulumi.Input.mapInputValue<
            CdnEdgeExtensionTarget,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      extensionChains: pulumi.decodeInput(
        map['extensionChains'],
        (value) => pulumi.decodeObjectList(
          value,
          CdnEdgeExtensionExtensionChain.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      target: pulumi.decodeObjectInput(
        map['target'],
        CdnEdgeExtensionTarget.fromMap,
      ),
    );
  }
}
