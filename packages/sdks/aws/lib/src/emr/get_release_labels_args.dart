// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_release_labels_filters.dart';

/// {@template pulumi_emr_get_release_labels_get_release_labels_args_doc}
/// Arguments for getReleaseLabels.
/// {@endtemplate}
/// {@macro pulumi_emr_get_release_labels_get_release_labels_args_doc}
class const GetReleaseLabelsArgs({
  /// Filters the results of the request. Prefix specifies the prefix of release labels to return. Application specifies the application (with/without version) of release labels to return. See Filters.
  final pulumi.Input<GetReleaseLabelsFilters?>? filters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            GetReleaseLabelsFilters,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        GetReleaseLabelsFilters.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
