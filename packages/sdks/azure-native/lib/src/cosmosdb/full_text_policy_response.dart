// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'full_text_path_response.dart';

/// Cosmos DB FullText Policy
class const FullTextPolicyResponse({
  /// The default language for a full text paths.
  final pulumi.Input<String?>? defaultLanguage,

  /// List of FullText Paths
  final pulumi.Input<List<FullTextPathResponse>?>? fullTextPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultLanguage': ?defaultLanguage,
      'fullTextPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<FullTextPathResponse>,
            List<Map<String, dynamic>>
          >(
            fullTextPaths,
            (value) =>
                pulumi.Input.encodeList<
                  FullTextPathResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultLanguage: pulumi.decodeOptionalInput(
        map['defaultLanguage'],
        pulumi.decodeString,
      ),
      fullTextPaths: pulumi.decodeOptionalInput(
        map['fullTextPaths'],
        (value) => pulumi.decodeObjectList(value, FullTextPathResponse.fromMap),
      ),
    );
  }
}
