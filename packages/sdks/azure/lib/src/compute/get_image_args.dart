// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_image_get_image_args_doc}
/// Arguments for getImage.
/// {@endtemplate}
/// {@macro pulumi_compute_get_image_get_image_args_doc}
class const GetImageArgs({
  /// The name of the Image.
  final pulumi.Input<String?>? name,

  /// Regex pattern of the image to match.
  final pulumi.Input<String?>? nameRegex,

  /// The Name of the Resource Group where this Image exists.
  required final pulumi.Input<String> resourceGroupName,

  /// By default when matching by regex, images are sorted by name in ascending order and the first match is chosen, to sort descending, set this flag.
  final pulumi.Input<bool?>? sortDescending,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nameRegex': ?nameRegex,
      'resourceGroupName': resourceGroupName,
      'sortDescending': ?sortDescending,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameRegex: pulumi.decodeOptionalInput(
        map['nameRegex'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sortDescending: pulumi.decodeOptionalInput(
        map['sortDescending'],
        pulumi.decodeBool,
      ),
    );
  }
}
