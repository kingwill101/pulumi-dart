// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudsearch_v1_get_search_application_args_doc}
/// Arguments for getSearchApplication.
/// {@endtemplate}
/// {@macro pulumi_cloudsearch_v1_get_search_application_args_doc}
class const GetSearchApplicationArgs({
  final pulumi.Input<bool?>? debugOptionsEnableDebugging,
  required final pulumi.Input<String> searchapplicationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'debugOptionsEnableDebugging': ?debugOptionsEnableDebugging,
      'searchapplicationId': searchapplicationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      debugOptionsEnableDebugging: pulumi.decodeOptionalInput(
        map['debugOptionsEnableDebugging'],
        pulumi.decodeBool,
      ),
      searchapplicationId: pulumi.decodeInput(
        map['searchapplicationId'],
        pulumi.decodeString,
      ),
    );
  }
}
