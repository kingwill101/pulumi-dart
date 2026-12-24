// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error.dart';
import 'springbootapps_properties_application_configurations.dart';
import 'springbootapps_properties_instances.dart';
import 'springbootapps_properties_miscs.dart';

/// The springbootapps resource definition.
class const SpringbootappsProperties({
  /// The name of SpringBootApp.
  final pulumi.Input<String?>? appName,

  /// The application port.
  final pulumi.Input<int?>? appPort,

  /// The application type, whether it is a SpringBoot app.
  final pulumi.Input<String?>? appType,

  /// The application configuration file list.
  final pulumi.Input<List<SpringbootappsPropertiesApplicationConfigurations>?>?
  applicationConfigurations,

  /// The artifact name of SpringBootApp.
  final pulumi.Input<String?>? artifactName,

  /// The application binding port list.
  final pulumi.Input<List<int>?>? bindingPorts,

  /// The jdk version in build.
  final pulumi.Input<String?>? buildJdkVersion,

  /// The certificate file list.
  final pulumi.Input<List<String>?>? certificates,

  /// The checksum of jar file.
  final pulumi.Input<String?>? checksum,

  /// The connection string list.
  final pulumi.Input<List<String>?>? connectionStrings,

  /// The dependency list.
  final pulumi.Input<List<String>?>? dependencies,

  /// The environment variable list.
  final pulumi.Input<List<String>?>? environments,

  /// The list of errors.
  final pulumi.Input<List<Error>?>? errors,

  /// The total instance count the app deployed.
  final pulumi.Input<int?>? instanceCount,

  /// The breakdown info for app instances on all the servers
  final pulumi.Input<List<SpringbootappsPropertiesInstances>?>? instances,

  /// The jar file location on the server.
  final pulumi.Input<String?>? jarFileLocation,

  /// The jvm heap memory allocated.
  final pulumi.Input<int?>? jvmMemoryInMB,

  /// The jvm options.
  final pulumi.Input<List<String>?>? jvmOptions,

  /// Resource labels
  final pulumi.Input<Map<String, String>?>? labels,

  /// Time when this springbootapps jar file was last modified.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Time when this springbootapps instance was last refreshed.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// The machine ARM id list the app belongs to.
  final pulumi.Input<List<String>?>? machineArmIds,

  /// The other types of date collected.
  final pulumi.Input<List<SpringbootappsPropertiesMiscs>?>? miscs,

  /// The jdk version installed on server
  final pulumi.Input<String?>? runtimeJdkVersion,

  /// The server list the app installed
  final pulumi.Input<List<String>?>? servers,

  /// The spring boot version.
  final pulumi.Input<String?>? springBootVersion,

  /// The static content location list.
  final pulumi.Input<List<String>?>? staticContentLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': ?appName,
      'appPort': ?appPort,
      'appType': ?appType,
      'applicationConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringbootappsPropertiesApplicationConfigurations>,
            List<Map<String, dynamic>>
          >(
            applicationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SpringbootappsPropertiesApplicationConfigurations,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'artifactName': ?artifactName,
      'bindingPorts': ?bindingPorts,
      'buildJdkVersion': ?buildJdkVersion,
      'certificates': ?certificates,
      'checksum': ?checksum,
      'connectionStrings': ?connectionStrings,
      'dependencies': ?dependencies,
      'environments': ?environments,
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<Error>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) => pulumi.Input.encodeList<Error, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'instanceCount': ?instanceCount,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringbootappsPropertiesInstances>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  SpringbootappsPropertiesInstances,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'jarFileLocation': ?jarFileLocation,
      'jvmMemoryInMB': ?jvmMemoryInMB,
      'jvmOptions': ?jvmOptions,
      'labels': ?labels,
      'lastModifiedTime': ?lastModifiedTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'machineArmIds': ?machineArmIds,
      'miscs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringbootappsPropertiesMiscs>,
            List<Map<String, dynamic>>
          >(
            miscs,
            (value) =>
                pulumi.Input.encodeList<
                  SpringbootappsPropertiesMiscs,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimeJdkVersion': ?runtimeJdkVersion,
      'servers': ?servers,
      'springBootVersion': ?springBootVersion,
      'staticContentLocations': ?staticContentLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      appPort: pulumi.decodeOptionalInput(map['appPort'], pulumi.decodeInt),
      appType: pulumi.decodeOptionalInput(map['appType'], pulumi.decodeString),
      applicationConfigurations: pulumi.decodeOptionalInput(
        map['applicationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringbootappsPropertiesApplicationConfigurations.fromMap,
        ),
      ),
      artifactName: pulumi.decodeOptionalInput(
        map['artifactName'],
        pulumi.decodeString,
      ),
      bindingPorts: pulumi.decodeOptionalInput(
        map['bindingPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      buildJdkVersion: pulumi.decodeOptionalInput(
        map['buildJdkVersion'],
        pulumi.decodeString,
      ),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      checksum: pulumi.decodeOptionalInput(
        map['checksum'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dependencies: pulumi.decodeOptionalInput(
        map['dependencies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, Error.fromMap),
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringbootappsPropertiesInstances.fromMap,
        ),
      ),
      jarFileLocation: pulumi.decodeOptionalInput(
        map['jarFileLocation'],
        pulumi.decodeString,
      ),
      jvmMemoryInMB: pulumi.decodeOptionalInput(
        map['jvmMemoryInMB'],
        pulumi.decodeInt,
      ),
      jvmOptions: pulumi.decodeOptionalInput(
        map['jvmOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      machineArmIds: pulumi.decodeOptionalInput(
        map['machineArmIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      miscs: pulumi.decodeOptionalInput(
        map['miscs'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringbootappsPropertiesMiscs.fromMap,
        ),
      ),
      runtimeJdkVersion: pulumi.decodeOptionalInput(
        map['runtimeJdkVersion'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeOptionalInput(
        map['servers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      springBootVersion: pulumi.decodeOptionalInput(
        map['springBootVersion'],
        pulumi.decodeString,
      ),
      staticContentLocations: pulumi.decodeOptionalInput(
        map['staticContentLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
