import 'package:task/core/utils/app_singleton.dart';
import 'package:task/core/widgets/custom_loading.dart';
import 'package:task/core/widgets/custom_progress_bar.dart';
import 'package:task/core/widgets/custom_scaffold.dart';
import 'package:task/core/widgets/widgets.dart';
import 'package:task/ui/screens/error/error_screen.dart';
import 'package:task/ui/screens/home/home_bloc.dart';
import 'package:task/ui/screens/home/home_state.dart';

class HomeMobScreen extends StatefulWidget {
  const HomeMobScreen({super.key});

  @override
  State<HomeMobScreen> createState() => _HomeMobScreenState();
}

class _HomeMobScreenState extends State<HomeMobScreen>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  late HomeBloc bloc;
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  @override
  void initState() {
    bloc = context.read<HomeBloc>();
    WidgetsBinding.instance.addObserver(this);
    bloc.checkPermission();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && bloc.isSettingsOpened) {
      bloc.isSettingsOpened = false;
      bloc.checkPermission();
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      isShowAppBar: false,
      disableSafeAreaTop: true,
      backgroundStatusBar: Colors.deepPurple,
      sidePadding: 0,
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeLoadingState) {
            CustomProgressBar.show(context);
          } else if (state is HomeLoanNonExistState) {
            CustomProgressBar.hide();
          } else if (state is HomeLoanExistState) {
            CustomProgressBar.hide();
          } else {
            CustomProgressBar.hide();
          }
        },
        builder: (context, state) {
          if (state is HomeStartedState || state is HomeTryAgainState) {
            return const CustomLoadingWidget();
          }
          if (state is HomeErrorState) {
            return ErrorScreen(
              message: state.message,
              onRetry: () {
                bloc.initialData();
              },
            );
          }
          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.deepPurple, Colors.indigo],
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      "📋 Home Details",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: ListView(
                        children: [
                          InkWell(
                            onTap: () {
                              bloc.startForegroundTask();
                            },
                            child: _buildInfoCard(
                              "📍 Location",
                              "Lat: ${AppSingleton.selectedObj?.lat ?? 00}, Lng: ${AppSingleton.selectedObj?.lng ?? 00}",
                              Icons.location_on,
                            ),
                          ),
                          _buildInfoCard(
                            "👤 User",
                            AppSingleton.userModel?.name ?? "",
                            Icons.person,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(String title, String subtitle, IconData icon) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.commonOpacity(0.9),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.commonOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.deepPurple.commonOpacity(0.1),
                child: Icon(icon, color: Colors.deepPurple),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
