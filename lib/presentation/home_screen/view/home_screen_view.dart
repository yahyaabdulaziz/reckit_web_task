import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reckit_web_task/presentation/core/constants/app_colors.dart';
import 'package:reckit_web_task/presentation/home_screen/view/widgets/desktop_header.dart';
import 'package:reckit_web_task/presentation/home_screen/view/widgets/mobile_header.dart';
import 'package:reckit_web_task/presentation/home_screen/view/widgets/page_title_section.dart';
import 'package:reckit_web_task/presentation/home_screen/view/widgets/trip_card.dart';
import 'package:reckit_web_task/presentation/home_screen/view_model/home_screen_cubit.dart';
import 'package:reckit_web_task/presentation/home_screen/view_model/home_screen_state.dart';

class HomeScreenView extends StatelessWidget {
  const HomeScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeScreenCubit(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          isMobile ? const MobileHeader() : const DesktopHeader(),
          PageTitleSection(isMobile: isMobile),
          Expanded(
            child: BlocBuilder<HomeScreenCubit, HomeScreenState>(
              builder: (context, state) {
                if (state is HomeScreenLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.accent,
                    ),
                  );
                } else if (state is HomeScreenLoaded) {
                  return Container(
                    color: AppColors.black,
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 16 : 40,
                      vertical: isMobile ? 16 : 24,
                    ),
                    child: isMobile
                        ? ListView.separated(
                      itemCount: state.trips.length,
                      separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return TripCardOverlay(
                          trip: state.trips[index],
                          isMobile: true,
                        );
                      },
                    )
                        : GridView.builder(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: _getCrossAxisCount(context),
                        crossAxisSpacing: 25,
                        mainAxisSpacing: 25,
                        childAspectRatio: .80
                      ),
                      itemCount: state.trips.length,
                      itemBuilder: (context, index) {
                        return TripCardOverlay(
                          trip: state.trips[index],
                          isMobile: false,
                        );
                      },
                    ),
                  );
                } else if (state is HomeScreenError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Error loading trips',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 18,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<HomeScreenCubit>().refreshTrips();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: AppColors.black,
                          ),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1400) {
      return 5;
    } else if (width > 1200) {
      return 4;
    } else if (width > 900) {
      return 3;
    } else if (width > 768) {
      return 2;
    } else {
      return 1;
    }
  }
}