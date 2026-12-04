import 'package:material_ui/material_ui.dart' hide BackButton;
import 'package:windenergy/features/domain/entities/profile.dart';
import 'package:windenergy/features/domain/entities/telemetry.dart';
import 'package:windenergy/features/domain/entities/turbine.dart';
import 'package:windenergy/features/ui/core/themes/default.dart';
import 'package:windenergy/features/ui/core/widget/custom_buttons.dart';
import 'package:windenergy/features/ui/core/widget/headers.dart';
import 'package:windenergy/features/ui/core/widget/hint_label.dart';
import 'package:windenergy/features/ui/core/widget/profile_button.dart';
import 'package:windenergy/features/ui/core/widget/total_power_card.dart';
import 'package:windenergy/features/ui/core/widget/turbine_cart.dart';

class TurbinesPage extends StatefulWidget {
  const TurbinesPage({super.key});

  @override
  State<TurbinesPage> createState() => _TurbinesPageState();
}

class _TurbinesPageState extends State<TurbinesPage> {
  final loading = false;
  final listTurbines = <Turbine>[
    Turbine(
      status: TurbineStatus.active,
      serialNumber: "AA01TM4",
      customName: "Turb. Bankoko",
      id: 1,
    ),
    Turbine(
      status: TurbineStatus.active,
      serialNumber: "AA01TM9",
      customName: "Turb. Yambi",
      id: 2,
    ),
    Turbine(
      status: TurbineStatus.inactive,
      serialNumber: "AA02TM4",
      customName: "Turb. Police",
      id: 3,
    ),
  ];
  final listTelemetry = <Telemetry>[
    Telemetry(turbineId: 1, rotationRpm: 312, powerW: 1.9),
    Telemetry(turbineId: 2, rotationRpm: 268, powerW: 1.5),
    Telemetry(turbineId: 3, rotationRpm: 312, powerW: 1.9),
  ];

  final profile = Profile(fullName: "John Doe");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DefaultColors.background,
      body: loading ? _buildLoader() : _buildForm(),
    );
  }

  Widget _buildLoader() {
    return Center(
      child: SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: DefaultColors.accent,
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BackButton(),
                Expanded(child: SizedBox()),
                ProfileButton(profile: profile),
              ],
            ),
            const SizedBox(height: 16),
            Header2(text: "Ny wind turbines"),
            const SizedBox(height: 16),
            HintLabel1(text: "0 turbines monitored."),
            const SizedBox(height: 20),
            TotalPowerCard(kw: 3.4),
            const SizedBox(height: 16),
            Expanded(
              child: listTurbines.isEmpty
                  ? const Center(
                      child: Text(
                        'No wind turbines for the moment.\nAdd the first one along with its serial number.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: DefaultColors.muted,
                          height: 1.5,
                        ),
                      ),
                    )
                  : ListView.separated(
                      itemCount: listTurbines.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) {
                        final turbine = listTurbines[i];
                        final telemetry = listTelemetry.firstWhere(
                          (t) => t.turbineId == turbine.id,
                        );
                        return TurbineCart(
                          turbine: turbine,
                          telemetry: telemetry,
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            CustomFilledButton(text: "+ Add a turbine", onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
