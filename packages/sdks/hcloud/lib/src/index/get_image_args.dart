// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_image_get_image_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_index_get_image_get_image_args_doc}
class const GetImageArgs({
  /// ID of the Image.
  final pulumi.Input<int?>? id,

  /// Include deprecated images.
  final pulumi.Input<bool?>? includeDeprecated,

  /// Sort results by created date, and return the most recent result.
  final pulumi.Input<bool?>? mostRecent,

  /// Name of the Image, only present when the type is `system`.
  final pulumi.Input<String?>? name,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector).
  final pulumi.Input<String?>? selector,

  /// Filter results by architecture, for example `x86` (default) or `arm`.
  final pulumi.Input<String?>? withArchitecture,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/hetzner#label-selector).
  final pulumi.Input<String?>? withSelector,

  /// Filter results by statuses, for example `creating` or `available`.
  final pulumi.Input<List<String>?>? withStatuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'includeDeprecated': ?includeDeprecated,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'selector': ?selector,
      'withArchitecture': ?withArchitecture,
      'withSelector': ?withSelector,
      'withStatuses': ?withStatuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      includeDeprecated: pulumi.decodeOptionalInput(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      mostRecent: pulumi.decodeOptionalInput(
        map['mostRecent'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      withArchitecture: pulumi.decodeOptionalInput(
        map['withArchitecture'],
        pulumi.decodeString,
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
