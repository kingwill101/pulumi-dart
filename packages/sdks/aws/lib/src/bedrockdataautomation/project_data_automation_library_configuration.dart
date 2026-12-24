// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_data_automation_library_configuration_library.dart';

class const ProjectDataAutomationLibraryConfiguration({
  /// Library to use. Only one library is supported. See `library` Block below.
  final pulumi.Input<ProjectDataAutomationLibraryConfigurationLibrary?>?
  library,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'library':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectDataAutomationLibraryConfigurationLibrary,
            Map<String, dynamic>
          >(library, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      library: pulumi.decodeOptionalObjectInput(
        map['library'],
        ProjectDataAutomationLibraryConfigurationLibrary.fromMap,
      ),
    );
  }
}
