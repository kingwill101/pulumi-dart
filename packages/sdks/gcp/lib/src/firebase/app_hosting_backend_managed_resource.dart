// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_hosting_backend_managed_resource_run_service.dart';

class const AppHostingBackendManagedResource({
  /// (Output)
  /// A managed Cloud Run
  /// [`service`](https://cloud.google.com/run/docs/reference/rest/v2/projects.locations.services#resource:-service).
  /// Structure is documented below.
  final pulumi.Input<List<AppHostingBackendManagedResourceRunService>?>?
  runServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppHostingBackendManagedResourceRunService>,
            List<Map<String, dynamic>>
          >(
            runServices,
            (value) =>
                pulumi.Input.encodeList<
                  AppHostingBackendManagedResourceRunService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runServices: pulumi.decodeOptionalInput(
        map['runServices'],
        (value) => pulumi.decodeObjectList(
          value,
          AppHostingBackendManagedResourceRunService.fromMap,
        ),
      ),
    );
  }
}
