import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_autonomous_vm_cluster_args.dart';
import 'cloud_autonomous_vm_cluster_maintenance_window.dart';
import 'cloud_autonomous_vm_cluster_state.dart';
import 'cloud_autonomous_vm_cluster_timeouts.dart';

/// Resource managing cloud autonomous vm cluster in AWS for Oracle Database@AWS.
///
/// You can find out more about Oracle Database@AWS from [User Guide](https://docs.aws.amazon.com/odb/latest/UserGuide/what-is-odb.html).
///
/// ## Example Usage
///
/// ### Basic Usage
///
///
/// ```typescript
/// import * as pulumi from "@pulumi/pulumi";
/// import * as aws from "@pulumi/aws";
///
/// const avmcWithMinimumParameters = new aws.odb.CloudAutonomousVmCluster("avmc_with_minimum_parameters", {
///     maintenanceWindow: {
///         preference: "NO_PREFERENCE",
///     },
///     cloudExadataInfrastructureId: "<aws_odb_cloud_exadata_infrastructure_id>",
///     odbNetworkId: "<aws_odb_network_id>",
///     displayName: "my_autonomous_vm_cluster",
///     autonomousDataStorageSizeInTbs: 5,
///     memoryPerOracleComputeUnitInGbs: 2,
///     totalContainerDatabases: 1,
///     cpuCoreCountPerNode: 40,
///     licenseModel: "LICENSE_INCLUDED",
///     dbServers: ["<my_db_server_id>"],
///     scanListenerPortTls: 8561,
///     scanListenerPortNonTls: 1024,
/// });
/// const avmcWithAllParams = new aws.odb.CloudAutonomousVmCluster("avmc_with_all_params", {
///     maintenanceWindow: {
///         daysOfWeeks: [
///             {
///                 name: "MONDAY",
///             },
///             {
///                 name: "TUESDAY",
///             },
///         ],
///         hoursOfDays: [
///             4,
///             16,
///         ],
///         leadTimeInWeeks: 3,
///         months: [
///             {
///                 name: "FEBRUARY",
///             },
///             {
///                 name: "MAY",
///             },
///             {
///                 name: "AUGUST",
///             },
///             {
///                 name: "NOVEMBER",
///             },
///         ],
///         preference: "CUSTOM_PREFERENCE",
///         weeksOfMonths: [
///             2,
///             4,
///         ],
///     },
///     description: "my first avmc",
///     timeZone: "UTC",
///     cloudExadataInfrastructureId: "<aws_odb_cloud_exadata_infrastructure_id>",
///     odbNetworkId: "<aws_odb_network_id>",
///     displayName: "my_autonomous_vm_cluster",
///     autonomousDataStorageSizeInTbs: 5,
///     memoryPerOracleComputeUnitInGbs: 2,
///     totalContainerDatabases: 1,
///     cpuCoreCountPerNode: 40,
///     licenseModel: "LICENSE_INCLUDED",
///     dbServers: [
///         "<my_db_server_1>",
///         "<my_db_server_2>",
///     ],
///     scanListenerPortTls: 8561,
///     scanListenerPortNonTls: 1024,
///     tags: {
///         env: "dev",
///     },
/// });
/// ```
/// ```python
/// import pulumi
/// import pulumi_aws as aws
///
/// avmc_with_minimum_parameters = aws.odb.CloudAutonomousVmCluster("avmc_with_minimum_parameters",
///     maintenance_window={
///         "preference": "NO_PREFERENCE",
///     },
///     cloud_exadata_infrastructure_id="<aws_odb_cloud_exadata_infrastructure_id>",
///     odb_network_id="<aws_odb_network_id>",
///     display_name="my_autonomous_vm_cluster",
///     autonomous_data_storage_size_in_tbs=float(5),
///     memory_per_oracle_compute_unit_in_gbs=2,
///     total_container_databases=1,
///     cpu_core_count_per_node=40,
///     license_model="LICENSE_INCLUDED",
///     db_servers=["<my_db_server_id>"],
///     scan_listener_port_tls=8561,
///     scan_listener_port_non_tls=1024)
/// avmc_with_all_params = aws.odb.CloudAutonomousVmCluster("avmc_with_all_params",
///     maintenance_window={
///         "days_of_weeks": [
///             {
///                 "name": "MONDAY",
///             },
///             {
///                 "name": "TUESDAY",
///             },
///         ],
///         "hours_of_days": [
///             4,
///             16,
///         ],
///         "lead_time_in_weeks": 3,
///         "months": [
///             {
///                 "name": "FEBRUARY",
///             },
///             {
///                 "name": "MAY",
///             },
///             {
///                 "name": "AUGUST",
///             },
///             {
///                 "name": "NOVEMBER",
///             },
///         ],
///         "preference": "CUSTOM_PREFERENCE",
///         "weeks_of_months": [
///             2,
///             4,
///         ],
///     },
///     description="my first avmc",
///     time_zone="UTC",
///     cloud_exadata_infrastructure_id="<aws_odb_cloud_exadata_infrastructure_id>",
///     odb_network_id="<aws_odb_network_id>",
///     display_name="my_autonomous_vm_cluster",
///     autonomous_data_storage_size_in_tbs=float(5),
///     memory_per_oracle_compute_unit_in_gbs=2,
///     total_container_databases=1,
///     cpu_core_count_per_node=40,
///     license_model="LICENSE_INCLUDED",
///     db_servers=[
///         "<my_db_server_1>",
///         "<my_db_server_2>",
///     ],
///     scan_listener_port_tls=8561,
///     scan_listener_port_non_tls=1024,
///     tags={
///         "env": "dev",
///     })
/// ```
/// ```csharp
/// using System.Collections.Generic;
/// using System.Linq;
/// using Pulumi;
/// using Aws = Pulumi.Aws;
///
/// return await Deployment.RunAsync(() =>
/// {
///     var avmcWithMinimumParameters = new Aws.Odb.CloudAutonomousVmCluster("avmc_with_minimum_parameters", new()
///     {
///         MaintenanceWindow = new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowArgs
///         {
///             Preference = "NO_PREFERENCE",
///         },
///         CloudExadataInfrastructureId = "<aws_odb_cloud_exadata_infrastructure_id>",
///         OdbNetworkId = "<aws_odb_network_id>",
///         DisplayName = "my_autonomous_vm_cluster",
///         AutonomousDataStorageSizeInTbs = 5.0,
///         MemoryPerOracleComputeUnitInGbs = 2,
///         TotalContainerDatabases = 1,
///         CpuCoreCountPerNode = 40,
///         LicenseModel = "LICENSE_INCLUDED",
///         DbServers = new[]
///         {
///             "<my_db_server_id>",
///         },
///         ScanListenerPortTls = 8561,
///         ScanListenerPortNonTls = 1024,
///     });
///
///     var avmcWithAllParams = new Aws.Odb.CloudAutonomousVmCluster("avmc_with_all_params", new()
///     {
///         MaintenanceWindow = new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowArgs
///         {
///             DaysOfWeeks = new[]
///             {
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs
///                 {
///                     Name = "MONDAY",
///                 },
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs
///                 {
///                     Name = "TUESDAY",
///                 },
///             },
///             HoursOfDays = new[]
///             {
///                 4,
///                 16,
///             },
///             LeadTimeInWeeks = 3,
///             Months = new[]
///             {
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowMonthArgs
///                 {
///                     Name = "FEBRUARY",
///                 },
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowMonthArgs
///                 {
///                     Name = "MAY",
///                 },
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowMonthArgs
///                 {
///                     Name = "AUGUST",
///                 },
///                 new Aws.Odb.Inputs.CloudAutonomousVmClusterMaintenanceWindowMonthArgs
///                 {
///                     Name = "NOVEMBER",
///                 },
///             },
///             Preference = "CUSTOM_PREFERENCE",
///             WeeksOfMonths = new[]
///             {
///                 2,
///                 4,
///             },
///         },
///         Description = "my first avmc",
///         TimeZone = "UTC",
///         CloudExadataInfrastructureId = "<aws_odb_cloud_exadata_infrastructure_id>",
///         OdbNetworkId = "<aws_odb_network_id>",
///         DisplayName = "my_autonomous_vm_cluster",
///         AutonomousDataStorageSizeInTbs = 5.0,
///         MemoryPerOracleComputeUnitInGbs = 2,
///         TotalContainerDatabases = 1,
///         CpuCoreCountPerNode = 40,
///         LicenseModel = "LICENSE_INCLUDED",
///         DbServers = new[]
///         {
///             "<my_db_server_1>",
///             "<my_db_server_2>",
///         },
///         ScanListenerPortTls = 8561,
///         ScanListenerPortNonTls = 1024,
///         Tags =
///         {
///             { "env", "dev" },
///         },
///     });
///
/// });
/// ```
/// ```go
/// package main
///
/// import (
/// 	"github.com/pulumi/pulumi-aws/sdk/v7/go/aws/odb"
/// 	"github.com/pulumi/pulumi/sdk/v3/go/pulumi"
/// )
///
/// func main() {
/// 	pulumi.Run(func(ctx *pulumi.Context) error {
/// 		_, err := odb.NewCloudAutonomousVmCluster(ctx, "avmc_with_minimum_parameters", &odb.CloudAutonomousVmClusterArgs{
/// 			MaintenanceWindow: &odb.CloudAutonomousVmClusterMaintenanceWindowArgs{
/// 				Preference: pulumi.String("NO_PREFERENCE"),
/// 			},
/// 			CloudExadataInfrastructureId:    pulumi.String("<aws_odb_cloud_exadata_infrastructure_id>"),
/// 			OdbNetworkId:                    pulumi.String("<aws_odb_network_id>"),
/// 			DisplayName:                     pulumi.String("my_autonomous_vm_cluster"),
/// 			AutonomousDataStorageSizeInTbs:  pulumi.Float64(5),
/// 			MemoryPerOracleComputeUnitInGbs: pulumi.Int(2),
/// 			TotalContainerDatabases:         pulumi.Int(1),
/// 			CpuCoreCountPerNode:             pulumi.Int(40),
/// 			LicenseModel:                    pulumi.String("LICENSE_INCLUDED"),
/// 			DbServers: pulumi.StringArray{
/// 				pulumi.String("<my_db_server_id>"),
/// 			},
/// 			ScanListenerPortTls:    pulumi.Int(8561),
/// 			ScanListenerPortNonTls: pulumi.Int(1024),
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		_, err = odb.NewCloudAutonomousVmCluster(ctx, "avmc_with_all_params", &odb.CloudAutonomousVmClusterArgs{
/// 			MaintenanceWindow: &odb.CloudAutonomousVmClusterMaintenanceWindowArgs{
/// 				DaysOfWeeks: odb.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArray{
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs{
/// 						Name: pulumi.String("MONDAY"),
/// 					},
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs{
/// 						Name: pulumi.String("TUESDAY"),
/// 					},
/// 				},
/// 				HoursOfDays: pulumi.IntArray{
/// 					pulumi.Int(4),
/// 					pulumi.Int(16),
/// 				},
/// 				LeadTimeInWeeks: pulumi.Int(3),
/// 				Months: odb.CloudAutonomousVmClusterMaintenanceWindowMonthArray{
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowMonthArgs{
/// 						Name: pulumi.String("FEBRUARY"),
/// 					},
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowMonthArgs{
/// 						Name: pulumi.String("MAY"),
/// 					},
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowMonthArgs{
/// 						Name: pulumi.String("AUGUST"),
/// 					},
/// 					&odb.CloudAutonomousVmClusterMaintenanceWindowMonthArgs{
/// 						Name: pulumi.String("NOVEMBER"),
/// 					},
/// 				},
/// 				Preference: pulumi.String("CUSTOM_PREFERENCE"),
/// 				WeeksOfMonths: pulumi.IntArray{
/// 					pulumi.Int(2),
/// 					pulumi.Int(4),
/// 				},
/// 			},
/// 			Description:                     pulumi.String("my first avmc"),
/// 			TimeZone:                        pulumi.String("UTC"),
/// 			CloudExadataInfrastructureId:    pulumi.String("<aws_odb_cloud_exadata_infrastructure_id>"),
/// 			OdbNetworkId:                    pulumi.String("<aws_odb_network_id>"),
/// 			DisplayName:                     pulumi.String("my_autonomous_vm_cluster"),
/// 			AutonomousDataStorageSizeInTbs:  pulumi.Float64(5),
/// 			MemoryPerOracleComputeUnitInGbs: pulumi.Int(2),
/// 			TotalContainerDatabases:         pulumi.Int(1),
/// 			CpuCoreCountPerNode:             pulumi.Int(40),
/// 			LicenseModel:                    pulumi.String("LICENSE_INCLUDED"),
/// 			DbServers: pulumi.StringArray{
/// 				pulumi.String("<my_db_server_1>"),
/// 				pulumi.String("<my_db_server_2>"),
/// 			},
/// 			ScanListenerPortTls:    pulumi.Int(8561),
/// 			ScanListenerPortNonTls: pulumi.Int(1024),
/// 			Tags: pulumi.StringMap{
/// 				"env": pulumi.String("dev"),
/// 			},
/// 		})
/// 		if err != nil {
/// 			return err
/// 		}
/// 		return nil
/// 	})
/// }
/// ```
/// ```hcl
/// terraform {
///   required_providers {
///     aws = {
///       source = "pulumi/aws"
///     }
///   }
/// }
///
/// resource "aws_odb_cloud_autonomous_vm_cluster" "avmc_with_minimum_parameters" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   maintenance_window {
///     preference = "NO_PREFERENCE"
///   }
///   cloud_exadata_infrastructure_id       = "<aws_odb_cloud_exadata_infrastructure_id>"
///   odb_network_id                        = "<aws_odb_network_id>"
///   display_name                          = "my_autonomous_vm_cluster"
///   autonomous_data_storage_size_in_tbs   = 5
///   memory_per_oracle_compute_unit_in_gbs = 2
///   total_container_databases             = 1
///   cpu_core_count_per_node               = 40
///   license_model                         = "LICENSE_INCLUDED"
///   db_servers                            = ["<my_db_server_id>"]
///   scan_listener_port_tls                = 8561
///   scan_listener_port_non_tls            = 1024
/// }
/// resource "aws_odb_cloud_autonomous_vm_cluster" "avmc_with_all_params" {
///   lifecycle {
///     create_before_destroy = true
///   }
///   maintenance_window {
///     days_of_week = [{
///       name = "MONDAY"
///       }, {
///       name = "TUESDAY"
///     }]
///     hours_of_day       = [4, 16]
///     lead_time_in_weeks = 3
///     months = [{
///       name = "FEBRUARY"
///       }, {
///       name = "MAY"
///       }, {
///       name = "AUGUST"
///       }, {
///       name = "NOVEMBER"
///     }]
///     preference     = "CUSTOM_PREFERENCE"
///     weeks_of_month = [2, 4]
///   }
///   description                           = "my first avmc"
///   time_zone                             = "UTC"
///   cloud_exadata_infrastructure_id       = "<aws_odb_cloud_exadata_infrastructure_id>"
///   odb_network_id                        = "<aws_odb_network_id>"
///   display_name                          = "my_autonomous_vm_cluster"
///   autonomous_data_storage_size_in_tbs   = 5
///   memory_per_oracle_compute_unit_in_gbs = 2
///   total_container_databases             = 1
///   cpu_core_count_per_node               = 40
///   license_model                         = "LICENSE_INCLUDED"
///   db_servers                            = ["<my_db_server_1>", "<my_db_server_2>"]
///   scan_listener_port_tls                = 8561
///   scan_listener_port_non_tls            = 1024
///   tags = {
///     "env" = "dev"
///   }
/// }
/// ```
/// ```java
/// package generated_program;
///
/// import com.pulumi.Context;
/// import com.pulumi.Pulumi;
/// import com.pulumi.core.Output;
/// import com.pulumi.aws.odb.CloudAutonomousVmCluster;
/// import com.pulumi.aws.odb.CloudAutonomousVmClusterArgs;
/// import com.pulumi.aws.odb.inputs.CloudAutonomousVmClusterMaintenanceWindowArgs;
/// import com.pulumi.aws.odb.inputs.CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs;
/// import com.pulumi.aws.odb.inputs.CloudAutonomousVmClusterMaintenanceWindowMonthArgs;
/// import java.util.ArrayList;
/// import java.util.Arrays;
/// import java.util.Map;
/// import java.io.File;
/// import java.nio.file.Files;
/// import java.nio.file.Paths;
///
/// public class App {
///     public static void main(String[] args) {
///         Pulumi.run(App::stack);
///     }
///
///     public static void stack(Context ctx) {
///         var avmcWithMinimumParameters = new CloudAutonomousVmCluster("avmcWithMinimumParameters", CloudAutonomousVmClusterArgs.builder()
///             .maintenanceWindow(CloudAutonomousVmClusterMaintenanceWindowArgs.builder()
///                 .preference("NO_PREFERENCE")
///                 .build())
///             .cloudExadataInfrastructureId("<aws_odb_cloud_exadata_infrastructure_id>")
///             .odbNetworkId("<aws_odb_network_id>")
///             .displayName("my_autonomous_vm_cluster")
///             .autonomousDataStorageSizeInTbs(5.0)
///             .memoryPerOracleComputeUnitInGbs(2)
///             .totalContainerDatabases(1)
///             .cpuCoreCountPerNode(40)
///             .licenseModel("LICENSE_INCLUDED")
///             .dbServers("<my_db_server_id>")
///             .scanListenerPortTls(8561)
///             .scanListenerPortNonTls(1024)
///             .build());
///
///         var avmcWithAllParams = new CloudAutonomousVmCluster("avmcWithAllParams", CloudAutonomousVmClusterArgs.builder()
///             .maintenanceWindow(CloudAutonomousVmClusterMaintenanceWindowArgs.builder()
///                 .daysOfWeeks(
///                     CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs.builder()
///                         .name("MONDAY")
///                         .build(),
///                     CloudAutonomousVmClusterMaintenanceWindowDaysOfWeekArgs.builder()
///                         .name("TUESDAY")
///                         .build())
///                 .hoursOfDays(
///                     4,
///                     16)
///                 .leadTimeInWeeks(3)
///                 .months(
///                     CloudAutonomousVmClusterMaintenanceWindowMonthArgs.builder()
///                         .name("FEBRUARY")
///                         .build(),
///                     CloudAutonomousVmClusterMaintenanceWindowMonthArgs.builder()
///                         .name("MAY")
///                         .build(),
///                     CloudAutonomousVmClusterMaintenanceWindowMonthArgs.builder()
///                         .name("AUGUST")
///                         .build(),
///                     CloudAutonomousVmClusterMaintenanceWindowMonthArgs.builder()
///                         .name("NOVEMBER")
///                         .build())
///                 .preference("CUSTOM_PREFERENCE")
///                 .weeksOfMonths(
///                     2,
///                     4)
///                 .build())
///             .description("my first avmc")
///             .timeZone("UTC")
///             .cloudExadataInfrastructureId("<aws_odb_cloud_exadata_infrastructure_id>")
///             .odbNetworkId("<aws_odb_network_id>")
///             .displayName("my_autonomous_vm_cluster")
///             .autonomousDataStorageSizeInTbs(5.0)
///             .memoryPerOracleComputeUnitInGbs(2)
///             .totalContainerDatabases(1)
///             .cpuCoreCountPerNode(40)
///             .licenseModel("LICENSE_INCLUDED")
///             .dbServers(
///                 "<my_db_server_1>",
///                 "<my_db_server_2>")
///             .scanListenerPortTls(8561)
///             .scanListenerPortNonTls(1024)
///             .tags(Map.of("env", "dev"))
///             .build());
///
///     }
/// }
/// ```
/// ```yaml
/// resources:
///   avmcWithMinimumParameters:
///     type: aws:odb:CloudAutonomousVmCluster
///     name: avmc_with_minimum_parameters
///     properties:
///       maintenanceWindow:
///         preference: NO_PREFERENCE
///       cloudExadataInfrastructureId: <aws_odb_cloud_exadata_infrastructure_id>
///       odbNetworkId: <aws_odb_network_id>
///       displayName: my_autonomous_vm_cluster
///       autonomousDataStorageSizeInTbs: 5
///       memoryPerOracleComputeUnitInGbs: 2
///       totalContainerDatabases: 1
///       cpuCoreCountPerNode: 40
///       licenseModel: LICENSE_INCLUDED
///       dbServers:
///         - <my_db_server_id>
///       scanListenerPortTls: 8561
///       scanListenerPortNonTls: 1024
///   avmcWithAllParams:
///     type: aws:odb:CloudAutonomousVmCluster
///     name: avmc_with_all_params
///     properties:
///       maintenanceWindow:
///         daysOfWeeks:
///           - name: MONDAY
///           - name: TUESDAY
///         hoursOfDays:
///           - 4
///           - 16
///         leadTimeInWeeks: 3
///         months:
///           - name: FEBRUARY
///           - name: MAY
///           - name: AUGUST
///           - name: NOVEMBER
///         preference: CUSTOM_PREFERENCE
///         weeksOfMonths:
///           - 2
///           - 4
///       description: my first avmc
///       timeZone: UTC
///       cloudExadataInfrastructureId: <aws_odb_cloud_exadata_infrastructure_id>
///       odbNetworkId: <aws_odb_network_id>
///       displayName: my_autonomous_vm_cluster
///       autonomousDataStorageSizeInTbs: 5
///       memoryPerOracleComputeUnitInGbs: 2
///       totalContainerDatabases: 1
///       cpuCoreCountPerNode: 40
///       licenseModel: LICENSE_INCLUDED
///       dbServers:
///         - <my_db_server_1>
///         - <my_db_server_2>
///       scanListenerPortTls: 8561
///       scanListenerPortNonTls: 1024
///       tags:
///         env: dev
/// ```
///
///
/// ## Import
///
/// Using `pulumi import`, import cloud autonomous vm cluster `id`. For example:
///
/// ```sh
/// $ pulumi import aws:odb/cloudAutonomousVmCluster:CloudAutonomousVmCluster example example
/// ```
class CloudAutonomousVmCluster extends pulumi.CustomResource {
  /// ARN for the Exadata infrastructure.
  late final pulumi.Output<String> arn;

  /// Progress of the current operation on the Autonomous VM cluster, as a percentage.
  late final pulumi.Output<double> autonomousDataStoragePercentage;

  /// Data storage size allocated for Autonomous Databases in the Autonomous VM cluster, in TB. Changing this will force terraform to create new resource.
  late final pulumi.Output<double> autonomousDataStorageSizeInTbs;

  /// Available data storage space for Autonomous Databases in the Autonomous VM cluster, in TB.
  late final pulumi.Output<double> availableAutonomousDataStorageSizeInTbs;

  /// Number of Autonomous CDBs that you can create with the currently available storage.
  late final pulumi.Output<int> availableContainerDatabases;

  /// Number of CPU cores available for allocation to Autonomous Databases.
  late final pulumi.Output<double> availableCpus;

  /// Exadata infrastructure ARN. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  late final pulumi.Output<String> cloudExadataInfrastructureArn;

  /// Exadata infrastructure ID. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  late final pulumi.Output<String> cloudExadataInfrastructureId;

  /// Compute model of the Autonomous VM cluster: ECPU or OCPU.
  late final pulumi.Output<String> computeModel;

  /// Total number of CPU cores in the Autonomous VM cluster.
  late final pulumi.Output<int> cpuCoreCount;

  /// Number of CPU cores enabled per node in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<int> cpuCoreCountPerNode;

  /// Percentage of total CPU cores currently in use in the Autonomous VM cluster.
  late final pulumi.Output<double> cpuPercentage;

  /// Date and time when the Autonomous VM cluster was created.
  late final pulumi.Output<String> createdAt;

  /// Total data storage allocated to the Autonomous VM cluster, in GB.
  late final pulumi.Output<double> dataStorageSizeInGbs;

  /// Total data storage allocated to the Autonomous VM cluster, in TB.
  late final pulumi.Output<double> dataStorageSizeInTbs;

  /// Database servers in the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<List<String>> dbServers;

  /// Description of the Autonomous VM cluster.
  late final pulumi.Output<String?> description;

  /// Display name of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<String> displayName;

  /// Domain name of the Autonomous VM cluster.
  late final pulumi.Output<String> domain;

  /// Minimum value to which you can scale down the Exadata storage, in TB.
  late final pulumi.Output<double> exadataStorageInTbsLowestScaledValue;

  /// Hostname of the Autonomous VM cluster.
  late final pulumi.Output<String> hostname;

  /// Whether mutual TLS (mTLS) authentication is enabled for the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<bool> isMtlsEnabledVmCluster;

  /// License model for the Autonomous VM cluster. Valid values are LICENSE_INCLUDED or BRING_YOUR_OWN_LICENSE. Changing this will force terraform to create new resource.
  late final pulumi.Output<String> licenseModel;

  /// Maintenance window of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<CloudAutonomousVmClusterMaintenanceWindow>
  maintenanceWindow;

  /// Minimum value to which you can scale down the maximum number of Autonomous CDBs.
  late final pulumi.Output<int> maxAcdsLowestScaledValue;

  /// Amount of memory allocated per Oracle Compute Unit, in GB. Changing this will force terraform to create new resource.
  late final pulumi.Output<int> memoryPerOracleComputeUnitInGbs;

  /// Total amount of memory allocated to the Autonomous VM cluster, in gigabytes(GB).
  late final pulumi.Output<int> memorySizeInGbs;

  /// Number of database server nodes in the Autonomous VM cluster.
  late final pulumi.Output<int> nodeCount;

  /// Number of Autonomous CDBs that can't be provisioned because of resource constraints.
  late final pulumi.Output<int> nonProvisionableAutonomousContainerDatabases;

  /// Name of the OCI resource anchor associated with this Autonomous VM cluster.
  late final pulumi.Output<String> ociResourceAnchorName;

  /// URL for accessing the OCI console page for this Autonomous VM cluster.
  late final pulumi.Output<String> ociUrl;

  /// Oracle Cloud Identifier (OCID) of the Autonomous VM cluster.
  late final pulumi.Output<String> ocid;

  /// ARN of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  late final pulumi.Output<String> odbNetworkArn;

  /// Unique identifier of the ODB network associated with this Autonomous VM Cluster. Changing this will force Terraform to create a new resource. Changing this will create a new resource. Either the combination of `cloudExadataInfrastructureId` and `odbNetworkId` or `cloudExadataInfrastructureArn` and `odbNetworkArn` must be used.
  late final pulumi.Output<String> odbNetworkId;

  /// Local node storage allocated to the Autonomous VM cluster, in gigabytes (GB).
  late final pulumi.Output<int> odbNodeStorageSizeInGbs;

  /// Progress of the current operation on the Autonomous VM cluster, as a percentage.
  late final pulumi.Output<double> percentProgress;

  /// Number of Autonomous CDBs that can be provisioned in the Autonomous VM cluster.
  late final pulumi.Output<int> provisionableAutonomousContainerDatabases;

  /// Number of Autonomous CDBs currently provisioned in the Autonomous VM cluster.
  late final pulumi.Output<int> provisionedAutonomousContainerDatabases;

  /// Number of CPUs provisioned in the Autonomous VM cluster.
  late final pulumi.Output<double> provisionedCpus;

  /// Number of CPU cores that can be reclaimed from terminated or scaled-down Autonomous Databases.
  late final pulumi.Output<double> reclaimableCpus;

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  late final pulumi.Output<String> region;

  /// Number of CPU cores reserved for system operations and redundancy.
  late final pulumi.Output<double> reservedCpus;

  /// SCAN listener port for non-TLS (TCP) protocol. The default is 1521. Changing this will force terraform to create new resource.
  late final pulumi.Output<int> scanListenerPortNonTls;

  /// SCAN listener port for TLS (TCP) protocol. The default is 2484. Changing this will force terraform to create new resource.
  late final pulumi.Output<int> scanListenerPortTls;

  /// Shape of the Exadata infrastructure for the Autonomous VM cluster.
  late final pulumi.Output<String> shape;

  /// Status of the Autonomous VM cluster. Possible values include CREATING, AVAILABLE, UPDATING, DELETING, DELETED, FAILED.
  late final pulumi.Output<String> status;

  /// Additional information about the current status of the Autonomous VM cluster.
  late final pulumi.Output<String> statusReason;

  /// Map of tags to assign to the exadata infrastructure. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  late final pulumi.Output<Map<String, String>?> tags;

  /// Combined set of user-defined and provider-defined tags.
  late final pulumi.Output<Map<String, String>> tagsAll;

  /// Expiration date and time of the database SSL certificate.
  late final pulumi.Output<String> timeDatabaseSslCertificateExpires;

  /// Expiration date and time of the ORDS certificate.
  late final pulumi.Output<String> timeOrdsCertificateExpires;

  /// Time zone of the Autonomous VM cluster. Changing this will force terraform to create new resource.
  late final pulumi.Output<String> timeZone;
  late final pulumi.Output<CloudAutonomousVmClusterTimeouts?> timeouts;

  /// Total number of Autonomous Container Databases that can be created with the allocated local storage. Changing this will force terraform to create new resource.
  ///
  /// The following arguments are optional:
  late final pulumi.Output<int> totalContainerDatabases;

  /// Creates a new [CloudAutonomousVmCluster].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [CloudAutonomousVmCluster]. {@macro pulumi_odb_cloud_autonomous_vm_cluster_cloud_autonomous_vm_cluster_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  CloudAutonomousVmCluster(
    String name, {
    CloudAutonomousVmClusterArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:odb/cloudAutonomousVmCluster:CloudAutonomousVmCluster',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(version: '7.58.0').merge(options),
       ) {
    arn = registerOutput<String>('arn');
    autonomousDataStoragePercentage = registerOutput<double>(
      'autonomousDataStoragePercentage',
    );
    autonomousDataStorageSizeInTbs = registerOutput<double>(
      'autonomousDataStorageSizeInTbs',
    );
    availableAutonomousDataStorageSizeInTbs = registerOutput<double>(
      'availableAutonomousDataStorageSizeInTbs',
    );
    availableContainerDatabases = registerOutput<int>(
      'availableContainerDatabases',
    );
    availableCpus = registerOutput<double>('availableCpus');
    cloudExadataInfrastructureArn = registerOutput<String>(
      'cloudExadataInfrastructureArn',
    );
    cloudExadataInfrastructureId = registerOutput<String>(
      'cloudExadataInfrastructureId',
    );
    computeModel = registerOutput<String>('computeModel');
    cpuCoreCount = registerOutput<int>('cpuCoreCount');
    cpuCoreCountPerNode = registerOutput<int>('cpuCoreCountPerNode');
    cpuPercentage = registerOutput<double>('cpuPercentage');
    createdAt = registerOutput<String>('createdAt');
    dataStorageSizeInGbs = registerOutput<double>('dataStorageSizeInGbs');
    dataStorageSizeInTbs = registerOutput<double>('dataStorageSizeInTbs');
    dbServers = registerOutput<List<String>>(
      'dbServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    description = registerOutput<String?>('description');
    displayName = registerOutput<String>('displayName');
    domain = registerOutput<String>('domain');
    exadataStorageInTbsLowestScaledValue = registerOutput<double>(
      'exadataStorageInTbsLowestScaledValue',
    );
    hostname = registerOutput<String>('hostname');
    isMtlsEnabledVmCluster = registerOutput<bool>('isMtlsEnabledVmCluster');
    licenseModel = registerOutput<String>('licenseModel');
    maintenanceWindow =
        registerOutput<CloudAutonomousVmClusterMaintenanceWindow>(
          'maintenanceWindow',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CloudAutonomousVmClusterMaintenanceWindow.fromMap,
          ),
        );
    maxAcdsLowestScaledValue = registerOutput<int>('maxAcdsLowestScaledValue');
    memoryPerOracleComputeUnitInGbs = registerOutput<int>(
      'memoryPerOracleComputeUnitInGbs',
    );
    memorySizeInGbs = registerOutput<int>('memorySizeInGbs');
    nodeCount = registerOutput<int>('nodeCount');
    nonProvisionableAutonomousContainerDatabases = registerOutput<int>(
      'nonProvisionableAutonomousContainerDatabases',
    );
    ociResourceAnchorName = registerOutput<String>('ociResourceAnchorName');
    ociUrl = registerOutput<String>('ociUrl');
    ocid = registerOutput<String>('ocid');
    odbNetworkArn = registerOutput<String>('odbNetworkArn');
    odbNetworkId = registerOutput<String>('odbNetworkId');
    odbNodeStorageSizeInGbs = registerOutput<int>('odbNodeStorageSizeInGbs');
    percentProgress = registerOutput<double>('percentProgress');
    provisionableAutonomousContainerDatabases = registerOutput<int>(
      'provisionableAutonomousContainerDatabases',
    );
    provisionedAutonomousContainerDatabases = registerOutput<int>(
      'provisionedAutonomousContainerDatabases',
    );
    provisionedCpus = registerOutput<double>('provisionedCpus');
    reclaimableCpus = registerOutput<double>('reclaimableCpus');
    region = registerOutput<String>('region');
    reservedCpus = registerOutput<double>('reservedCpus');
    scanListenerPortNonTls = registerOutput<int>('scanListenerPortNonTls');
    scanListenerPortTls = registerOutput<int>('scanListenerPortTls');
    shape = registerOutput<String>('shape');
    status = registerOutput<String>('status');
    statusReason = registerOutput<String>('statusReason');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeDatabaseSslCertificateExpires = registerOutput<String>(
      'timeDatabaseSslCertificateExpires',
    );
    timeOrdsCertificateExpires = registerOutput<String>(
      'timeOrdsCertificateExpires',
    );
    timeZone = registerOutput<String>('timeZone');
    timeouts = registerOutput<CloudAutonomousVmClusterTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        CloudAutonomousVmClusterTimeouts.fromMap,
      ),
    );
    totalContainerDatabases = registerOutput<int>('totalContainerDatabases');
  }

  /// Gets an existing [CloudAutonomousVmCluster] resource's state with the given [name] and [id].
  static CloudAutonomousVmCluster get(
    String name,
    pulumi.Input<String> id, {
    CloudAutonomousVmClusterState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return CloudAutonomousVmCluster._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  CloudAutonomousVmCluster._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'aws:odb/cloudAutonomousVmCluster:CloudAutonomousVmCluster',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    arn = registerOutput<String>('arn');
    autonomousDataStoragePercentage = registerOutput<double>(
      'autonomousDataStoragePercentage',
    );
    autonomousDataStorageSizeInTbs = registerOutput<double>(
      'autonomousDataStorageSizeInTbs',
    );
    availableAutonomousDataStorageSizeInTbs = registerOutput<double>(
      'availableAutonomousDataStorageSizeInTbs',
    );
    availableContainerDatabases = registerOutput<int>(
      'availableContainerDatabases',
    );
    availableCpus = registerOutput<double>('availableCpus');
    cloudExadataInfrastructureArn = registerOutput<String>(
      'cloudExadataInfrastructureArn',
    );
    cloudExadataInfrastructureId = registerOutput<String>(
      'cloudExadataInfrastructureId',
    );
    computeModel = registerOutput<String>('computeModel');
    cpuCoreCount = registerOutput<int>('cpuCoreCount');
    cpuCoreCountPerNode = registerOutput<int>('cpuCoreCountPerNode');
    cpuPercentage = registerOutput<double>('cpuPercentage');
    createdAt = registerOutput<String>('createdAt');
    dataStorageSizeInGbs = registerOutput<double>('dataStorageSizeInGbs');
    dataStorageSizeInTbs = registerOutput<double>('dataStorageSizeInTbs');
    dbServers = registerOutput<List<String>>(
      'dbServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    description = registerOutput<String?>('description');
    displayName = registerOutput<String>('displayName');
    domain = registerOutput<String>('domain');
    exadataStorageInTbsLowestScaledValue = registerOutput<double>(
      'exadataStorageInTbsLowestScaledValue',
    );
    hostname = registerOutput<String>('hostname');
    isMtlsEnabledVmCluster = registerOutput<bool>('isMtlsEnabledVmCluster');
    licenseModel = registerOutput<String>('licenseModel');
    maintenanceWindow =
        registerOutput<CloudAutonomousVmClusterMaintenanceWindow>(
          'maintenanceWindow',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CloudAutonomousVmClusterMaintenanceWindow.fromMap,
          ),
        );
    maxAcdsLowestScaledValue = registerOutput<int>('maxAcdsLowestScaledValue');
    memoryPerOracleComputeUnitInGbs = registerOutput<int>(
      'memoryPerOracleComputeUnitInGbs',
    );
    memorySizeInGbs = registerOutput<int>('memorySizeInGbs');
    nodeCount = registerOutput<int>('nodeCount');
    nonProvisionableAutonomousContainerDatabases = registerOutput<int>(
      'nonProvisionableAutonomousContainerDatabases',
    );
    ociResourceAnchorName = registerOutput<String>('ociResourceAnchorName');
    ociUrl = registerOutput<String>('ociUrl');
    ocid = registerOutput<String>('ocid');
    odbNetworkArn = registerOutput<String>('odbNetworkArn');
    odbNetworkId = registerOutput<String>('odbNetworkId');
    odbNodeStorageSizeInGbs = registerOutput<int>('odbNodeStorageSizeInGbs');
    percentProgress = registerOutput<double>('percentProgress');
    provisionableAutonomousContainerDatabases = registerOutput<int>(
      'provisionableAutonomousContainerDatabases',
    );
    provisionedAutonomousContainerDatabases = registerOutput<int>(
      'provisionedAutonomousContainerDatabases',
    );
    provisionedCpus = registerOutput<double>('provisionedCpus');
    reclaimableCpus = registerOutput<double>('reclaimableCpus');
    region = registerOutput<String>('region');
    reservedCpus = registerOutput<double>('reservedCpus');
    scanListenerPortNonTls = registerOutput<int>('scanListenerPortNonTls');
    scanListenerPortTls = registerOutput<int>('scanListenerPortTls');
    shape = registerOutput<String>('shape');
    status = registerOutput<String>('status');
    statusReason = registerOutput<String>('statusReason');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeDatabaseSslCertificateExpires = registerOutput<String>(
      'timeDatabaseSslCertificateExpires',
    );
    timeOrdsCertificateExpires = registerOutput<String>(
      'timeOrdsCertificateExpires',
    );
    timeZone = registerOutput<String>('timeZone');
    timeouts = registerOutput<CloudAutonomousVmClusterTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        CloudAutonomousVmClusterTimeouts.fromMap,
      ),
    );
    totalContainerDatabases = registerOutput<int>('totalContainerDatabases');
  }

  /// Creates a typed reference to an existing [CloudAutonomousVmCluster] resource.
  CloudAutonomousVmCluster.reference(String urn)
    : super(
        'aws:odb/cloudAutonomousVmCluster:CloudAutonomousVmCluster',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    arn = registerOutput<String>('arn');
    autonomousDataStoragePercentage = registerOutput<double>(
      'autonomousDataStoragePercentage',
    );
    autonomousDataStorageSizeInTbs = registerOutput<double>(
      'autonomousDataStorageSizeInTbs',
    );
    availableAutonomousDataStorageSizeInTbs = registerOutput<double>(
      'availableAutonomousDataStorageSizeInTbs',
    );
    availableContainerDatabases = registerOutput<int>(
      'availableContainerDatabases',
    );
    availableCpus = registerOutput<double>('availableCpus');
    cloudExadataInfrastructureArn = registerOutput<String>(
      'cloudExadataInfrastructureArn',
    );
    cloudExadataInfrastructureId = registerOutput<String>(
      'cloudExadataInfrastructureId',
    );
    computeModel = registerOutput<String>('computeModel');
    cpuCoreCount = registerOutput<int>('cpuCoreCount');
    cpuCoreCountPerNode = registerOutput<int>('cpuCoreCountPerNode');
    cpuPercentage = registerOutput<double>('cpuPercentage');
    createdAt = registerOutput<String>('createdAt');
    dataStorageSizeInGbs = registerOutput<double>('dataStorageSizeInGbs');
    dataStorageSizeInTbs = registerOutput<double>('dataStorageSizeInTbs');
    dbServers = registerOutput<List<String>>(
      'dbServers',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    description = registerOutput<String?>('description');
    displayName = registerOutput<String>('displayName');
    domain = registerOutput<String>('domain');
    exadataStorageInTbsLowestScaledValue = registerOutput<double>(
      'exadataStorageInTbsLowestScaledValue',
    );
    hostname = registerOutput<String>('hostname');
    isMtlsEnabledVmCluster = registerOutput<bool>('isMtlsEnabledVmCluster');
    licenseModel = registerOutput<String>('licenseModel');
    maintenanceWindow =
        registerOutput<CloudAutonomousVmClusterMaintenanceWindow>(
          'maintenanceWindow',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            CloudAutonomousVmClusterMaintenanceWindow.fromMap,
          ),
        );
    maxAcdsLowestScaledValue = registerOutput<int>('maxAcdsLowestScaledValue');
    memoryPerOracleComputeUnitInGbs = registerOutput<int>(
      'memoryPerOracleComputeUnitInGbs',
    );
    memorySizeInGbs = registerOutput<int>('memorySizeInGbs');
    nodeCount = registerOutput<int>('nodeCount');
    nonProvisionableAutonomousContainerDatabases = registerOutput<int>(
      'nonProvisionableAutonomousContainerDatabases',
    );
    ociResourceAnchorName = registerOutput<String>('ociResourceAnchorName');
    ociUrl = registerOutput<String>('ociUrl');
    ocid = registerOutput<String>('ocid');
    odbNetworkArn = registerOutput<String>('odbNetworkArn');
    odbNetworkId = registerOutput<String>('odbNetworkId');
    odbNodeStorageSizeInGbs = registerOutput<int>('odbNodeStorageSizeInGbs');
    percentProgress = registerOutput<double>('percentProgress');
    provisionableAutonomousContainerDatabases = registerOutput<int>(
      'provisionableAutonomousContainerDatabases',
    );
    provisionedAutonomousContainerDatabases = registerOutput<int>(
      'provisionedAutonomousContainerDatabases',
    );
    provisionedCpus = registerOutput<double>('provisionedCpus');
    reclaimableCpus = registerOutput<double>('reclaimableCpus');
    region = registerOutput<String>('region');
    reservedCpus = registerOutput<double>('reservedCpus');
    scanListenerPortNonTls = registerOutput<int>('scanListenerPortNonTls');
    scanListenerPortTls = registerOutput<int>('scanListenerPortTls');
    shape = registerOutput<String>('shape');
    status = registerOutput<String>('status');
    statusReason = registerOutput<String>('statusReason');
    tags = registerOutput<Map<String, String>?>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    tagsAll = registerOutput<Map<String, String>>(
      'tagsAll',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    timeDatabaseSslCertificateExpires = registerOutput<String>(
      'timeDatabaseSslCertificateExpires',
    );
    timeOrdsCertificateExpires = registerOutput<String>(
      'timeOrdsCertificateExpires',
    );
    timeZone = registerOutput<String>('timeZone');
    timeouts = registerOutput<CloudAutonomousVmClusterTimeouts?>(
      'timeouts',
      decoder: (raw) => pulumi.decodeNullableObject(
        raw,
        CloudAutonomousVmClusterTimeouts.fromMap,
      ),
    );
    totalContainerDatabases = registerOutput<int>('totalContainerDatabases');
  }
}
