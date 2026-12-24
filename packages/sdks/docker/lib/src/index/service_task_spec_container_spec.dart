// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_task_spec_container_spec_config.dart';
import 'service_task_spec_container_spec_dns_config.dart';
import 'service_task_spec_container_spec_healthcheck.dart';
import 'service_task_spec_container_spec_host.dart';
import 'service_task_spec_container_spec_label.dart';
import 'service_task_spec_container_spec_mount.dart';
import 'service_task_spec_container_spec_privileges.dart';
import 'service_task_spec_container_spec_secret.dart';

class const ServiceTaskSpecContainerSpec({
  /// Arguments to the command
  final pulumi.Input<List<String>?>? args,

  /// List of Linux capabilities to add to the container
  final pulumi.Input<List<String>?>? capAdds,

  /// List of Linux capabilities to drop from the container
  final pulumi.Input<List<String>?>? capDrops,

  /// The command/entrypoint to be run in the image. According to the [docker cli](https://github.com/docker/cli/blob/v20.10.7/cli/command/service/opts.go#L705) the override of the entrypoint is also passed to the `command` property and there is no `entrypoint` attribute in the `ContainerSpec` of the service.
  final pulumi.Input<List<String>?>? commands,

  /// References to zero or more configs that will be exposed to the service
  final pulumi.Input<List<ServiceTaskSpecContainerSpecConfig>?>? configs,

  /// The working directory for commands to run in
  final pulumi.Input<String?>? dir,

  /// Specification for DNS related configurations in resolver configuration file (`resolv.conf`)
  final pulumi.Input<ServiceTaskSpecContainerSpecDnsConfig?>? dnsConfig,

  /// A list of environment variables in the form VAR="value"
  final pulumi.Input<Map<String, String>?>? env,

  /// A list of additional groups that the container process will run as
  final pulumi.Input<List<String>?>? groups,

  /// A test to perform to check that the container is healthy. It works in the same way, and has the same default values, as the HEALTHCHECK Dockerfile instruction set by the service's Docker image. Your Compose file can override the values set in the Dockerfile.
  final pulumi.Input<ServiceTaskSpecContainerSpecHealthcheck?>? healthcheck,

  /// The hostname to use for the container, as a valid RFC 1123 hostname
  final pulumi.Input<String?>? hostname,

  /// A list of hostname/IP mappings to add to the container's hosts file
  final pulumi.Input<List<ServiceTaskSpecContainerSpecHost>?>? hosts,

  /// The image name to use for the containers of the service, like `nginx:1.17.6`. Also use the data-source or resource of `docker.RemoteImage` with the `repoDigest` or `docker.RegistryImage` with the `name` attribute for this, as shown in the examples.
  required final pulumi.Input<String> image,

  /// Configured whether an init process should be injected for this container. If unset this will default to the `dockerd` defaults.
  final pulumi.Input<bool?>? init,

  /// Isolation technology of the containers running the service. (Windows only). Defaults to `default`.
  final pulumi.Input<String?>? isolation,

  /// User-defined key/value metadata
  final pulumi.Input<List<ServiceTaskSpecContainerSpecLabel>?>? labels,

  /// Specification for mounts to be added to containers created as part of the service
  final pulumi.Input<List<ServiceTaskSpecContainerSpecMount>?>? mounts,

  /// Security options for the container
  final pulumi.Input<ServiceTaskSpecContainerSpecPrivileges?>? privileges,

  /// Mount the container's root filesystem as read only
  final pulumi.Input<bool?>? readOnly,

  /// References to zero or more secrets that will be exposed to the service
  final pulumi.Input<List<ServiceTaskSpecContainerSpecSecret>?>? secrets,

  /// Amount of time to wait for the container to terminate before forcefully removing it (ms|s|m|h). If not specified or '0s' the destroy will not check if all tasks/containers of the service terminate.
  final pulumi.Input<String?>? stopGracePeriod,

  /// Signal to stop the container
  final pulumi.Input<String?>? stopSignal,

  /// Sysctls config (Linux only)
  final pulumi.Input<Map<String, String>?>? sysctl,

  /// The user inside the container
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'capAdds': ?capAdds,
      'capDrops': ?capDrops,
      'commands': ?commands,
      'configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dir': ?dir,
      'dnsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecDnsConfig,
            Map<String, dynamic>
          >(dnsConfig, (value) => value.toMap()),
      'env': ?env,
      'groups': ?groups,
      'healthcheck':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecHealthcheck,
            Map<String, dynamic>
          >(healthcheck, (value) => value.toMap()),
      'hostname': ?hostname,
      'hosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecHost>,
            List<Map<String, dynamic>>
          >(
            hosts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecHost,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'init': ?init,
      'isolation': ?isolation,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecLabel>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecMount>,
            List<Map<String, dynamic>>
          >(
            mounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privileges':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecPrivileges,
            Map<String, dynamic>
          >(privileges, (value) => value.toMap()),
      'readOnly': ?readOnly,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTaskSpecContainerSpecSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTaskSpecContainerSpecSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stopGracePeriod': ?stopGracePeriod,
      'stopSignal': ?stopSignal,
      'sysctl': ?sysctl,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capAdds: pulumi.decodeOptionalInput(
        map['capAdds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capDrops: pulumi.decodeOptionalInput(
        map['capDrops'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecConfig.fromMap,
        ),
      ),
      dir: pulumi.decodeOptionalInput(map['dir'], pulumi.decodeString),
      dnsConfig: pulumi.decodeOptionalObjectInput(
        map['dnsConfig'],
        ServiceTaskSpecContainerSpecDnsConfig.fromMap,
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthcheck: pulumi.decodeOptionalObjectInput(
        map['healthcheck'],
        ServiceTaskSpecContainerSpecHealthcheck.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecHost.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      init: pulumi.decodeOptionalInput(map['init'], pulumi.decodeBool),
      isolation: pulumi.decodeOptionalInput(
        map['isolation'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecLabel.fromMap,
        ),
      ),
      mounts: pulumi.decodeOptionalInput(
        map['mounts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecMount.fromMap,
        ),
      ),
      privileges: pulumi.decodeOptionalObjectInput(
        map['privileges'],
        ServiceTaskSpecContainerSpecPrivileges.fromMap,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTaskSpecContainerSpecSecret.fromMap,
        ),
      ),
      stopGracePeriod: pulumi.decodeOptionalInput(
        map['stopGracePeriod'],
        pulumi.decodeString,
      ),
      stopSignal: pulumi.decodeOptionalInput(
        map['stopSignal'],
        pulumi.decodeString,
      ),
      sysctl: pulumi.decodeOptionalInput(
        map['sysctl'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
