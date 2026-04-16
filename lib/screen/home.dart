import 'package:flutter/material.dart';
import 'package:teacher_point/core/color.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GradePrecision')),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الدقة في كل',
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              Text(
                'إحداثية',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: ColorsApp.primary,
                ),
              ),
              Text('''
يعمل GradePrecision على تحويل البيانات المعمارية الخام إلى رؤى إنشائية عالية الجودة. استمتع بتجربة أداة مصممة لصرامة الهندسة الحديثة والوضوح الجمالي.
''', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
              SizedBox(height: 50),
              Center(
                child: SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [Text('ابدأ الان'), Icon(Icons.arrow_forward)],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
