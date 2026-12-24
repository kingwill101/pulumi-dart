// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_images_get_images_args_doc}
/// Arguments for getImages.
/// {@endtemplate}
/// {@macro pulumi_index_get_images_get_images_args_doc}
class const GetImagesArgs({
  /// Include deprecated images.
  final pulumi.Input<bool?>? includeDeprecated,

  /// Sort results by created date.
  final pulumi.Input<bool?>? mostRecent,

  /// Filter results by architecture, for example `x86` or `arm`.
  final pulumi.Input<List<String>?>? withArchitectures,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final pulumi.Input<String?>? withSelector,

  /// Filter results by statuses, for example `creating` or `available`.
  final pulumi.Input<List<String>?>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeDeprecated': ?includeDeprecated,
      'mostRecent': ?mostRecent,
      'withArchitectures': ?withArchitectures,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeDeprecated: pulumi.decodeOptionalInput(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      withArchitectures: pulumi.decodeOptionalInput(
        map['withArchitectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      withSelector: pulumi.decodeOptionalInput(
        map['withSelector'],
        pulumi.decodeString,
      ),
      withStatuses: pulumi.decodeOptionalInput(
        map['withStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
