import 'package:flutter/material.dart';

/*  Template for displaying a SimpleDialog with two buttons. 
Style is based on MtThemeData but properties may be overridden 
as necessary. */

// ignore: unused_element
nameOfMethod(context) {
  return showDialog(
      context: context,
      builder: (
        context,
      ) {
        return SimpleDialog(
          title: Center(
            child: Text(
              '[Dialog title]',
            ),
          ),
          contentPadding: EdgeInsets.only(
            left: 10,
            right: 10,
          ),
          children: [
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, right: 8.0),
              child: Text(
                '[Dialog body]',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 25.0,
                right: 25.0,
                bottom: 20,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context), //Add action
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                      child: Text('[Label for left button]'),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context), //Add action
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                      child: Text(
                        '[Label for right button]',
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        );
      });
}
