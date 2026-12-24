// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabasePropertiesConnectionUrl({
  /// Oracle Application Express (APEX) URL.
  final pulumi.Input<String?>? apexUri,

  /// The URL of the Database Transforms for the Autonomous Database.
  final pulumi.Input<String?>? databaseTransformsUri,

  /// The URL of the Graph Studio for the Autonomous Database.
  final pulumi.Input<String?>? graphStudioUri,

  /// The URL of the Oracle Machine Learning (OML) Notebook for the Autonomous
  /// Database.
  final pulumi.Input<String?>? machineLearningNotebookUri,

  /// The URL of Machine Learning user management the Autonomous Database.
  final pulumi.Input<String?>? machineLearningUserManagementUri,

  /// The URL of the MongoDB API for the Autonomous Database.
  final pulumi.Input<String?>? mongoDbUri,

  /// The Oracle REST Data Services (ORDS) URL of the Web Access for the
  /// Autonomous Database.
  final pulumi.Input<String?>? ordsUri,

  /// The URL of the Oracle SQL Developer Web for the Autonomous Database.
  final pulumi.Input<String?>? sqlDevWebUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apexUri': ?apexUri,
      'databaseTransformsUri': ?databaseTransformsUri,
      'graphStudioUri': ?graphStudioUri,
      'machineLearningNotebookUri': ?machineLearningNotebookUri,
      'machineLearningUserManagementUri': ?machineLearningUserManagementUri,
      'mongoDbUri': ?mongoDbUri,
      'ordsUri': ?ordsUri,
      'sqlDevWebUri': ?sqlDevWebUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apexUri: pulumi.decodeOptionalInput(map['apexUri'], pulumi.decodeString),
      databaseTransformsUri: pulumi.decodeOptionalInput(
        map['databaseTransformsUri'],
        pulumi.decodeString,
      ),
      graphStudioUri: pulumi.decodeOptionalInput(
        map['graphStudioUri'],
        pulumi.decodeString,
      ),
      machineLearningNotebookUri: pulumi.decodeOptionalInput(
        map['machineLearningNotebookUri'],
        pulumi.decodeString,
      ),
      machineLearningUserManagementUri: pulumi.decodeOptionalInput(
        map['machineLearningUserManagementUri'],
        pulumi.decodeString,
      ),
      mongoDbUri: pulumi.decodeOptionalInput(
        map['mongoDbUri'],
        pulumi.decodeString,
      ),
      ordsUri: pulumi.decodeOptionalInput(map['ordsUri'], pulumi.decodeString),
      sqlDevWebUri: pulumi.decodeOptionalInput(
        map['sqlDevWebUri'],
        pulumi.decodeString,
      ),
    );
  }
}
