// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSolutionConfig.
class const GetSolutionConfigResult({
  /// Gets or sets the publisher sas uri for the solution.
  final String? publisherSasUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publisherSasUri': ?publisherSasUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publisherSasUri: pulumi.decodeOptional(
        map['publisherSasUri'],
        pulumi.decodeString,
      ),
    );
  }
}
