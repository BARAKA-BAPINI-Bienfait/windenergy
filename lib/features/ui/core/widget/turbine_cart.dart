import 'package:material_ui/material_ui.dart';
import 'package:windenergy/features/domain/entities/telemetry.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/ui_utils/ui_utils.dart';
import 'package:windenergy/features/ui/core/widget/custom_card.dart';
import 'package:windenergy/features/ui/core/widget/metric_indicator.dart';
import 'package:windenergy/features/ui/core/widget/turbine_stauts_indicator.dart';

class TurbineCart extends StatelessWidget {
  final Turbine turbine;
  final Telemetry telemetry;
  final void Function()? onTap;
  const TurbineCart({
    super.key,
    this.onTap,
    required this.turbine,
    required this.telemetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      turbine.customName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'N° ${turbine.serialNumber}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: DefaultColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              TurbineStautsIndicator(
                label: turbine.statusDesc,
                onLine: turbine.isOnline,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: MetricIndicator(
                  label: 'Puissance',
                  value: '${UiUtils.fmtNum(telemetry.powerW)} kW',
                ),
              ),
              Expanded(
                child: MetricIndicator(
                  label: 'Rotation',
                  value: '${telemetry.rotationRpm.round()} tr/min',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
