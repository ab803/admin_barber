import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/Models/ServiceModel.dart';
import '../../../core/Utilities/Styles.dart';
import '../ViewModel/service_cubit.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const ServiceCard({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightCard,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          service.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          "\$${service.price.toStringAsFixed(2)}" ,
          style: const TextStyle(color: AppColors.lightSecondaryText),
        ),
        trailing: IconButton(onPressed: (){
          context.read<ServiceCubit>().deleteService(service.id);
        }, icon: Icon(Icons.delete, color: Colors.red,)),
        onTap: (){
          context.push("/editService", extra: service);
        },
      ),
    );
  }
}
