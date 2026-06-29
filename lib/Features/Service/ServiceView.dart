import 'package:adminbarber/core/Utilities/TextStyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/ServiceModel.dart';
import '../../core/Utilities/Styles.dart';
import '../Drawer.dart';
import 'ServiceRepo.dart';
import 'ViewModel/service_cubit.dart';
import 'ViewModel/service_state.dart';
import 'Widgets/serviceCard.dart';

class ServiceView extends StatelessWidget {
  final ServiceRepo serviceRepo;

  const ServiceView({Key? key, required this.serviceRepo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceCubit(serviceRepo)..loadServices(),
      child: Scaffold(
        backgroundColor: AppColors.lightBackground,
        appBar: AppBar(
            title: const Text('Service Management',
              style: TextStyle(color: AppColors.primaryNavy, fontSize: 24, fontWeight: FontWeight.bold),),
            leading:Builder(
              builder: (context) => IconButton(
                icon: Icon(Icons.menu, color: AppColors.primaryNavy),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),
            centerTitle: true,
            backgroundColor: AppColors.lightBackground,
            elevation: 0
        ),
        drawer:  const AdminDrawer(),
        body: BlocBuilder<ServiceCubit, ServiceState>(
          builder: (context, state) {
            if (state is ServiceLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ServiceError) {
              return Center(child: Text(state.message));
            } else if (state is ServiceLoaded) {
              return ListView.builder(
                itemCount: state.services.length,
                itemBuilder: (context, index) {
                  final service = state.services[index];
                  return ServiceCard(service: service);
                },
              );
            }
            return const Center(child: Text('No services found.'));
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
              backgroundColor: AppColors.accentyellow,
              onPressed: () {
               context.go('/add-service');
              },
              label: Row(
                children: [
                  const Icon(Icons.add ,color: AppColors.primaryNavy,),
                  const SizedBox(width: 8),
                  Text("Add Service", style: AppTextStyles.button(AppColors.primaryNavy),)
                ],
              )
            ),


      ),
    );
  }
}