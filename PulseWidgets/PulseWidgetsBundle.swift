//
//  PulseWidgetsBundle.swift
//  PulseWidgets
//
//  Created by David Wells on 1/19/26.
//

import WidgetKit
import SwiftUI

@main
struct PulseWidgetsBundle: WidgetBundle {
    var body: some Widget {
        PulseWidgets()
        PulseWidgetsControl()
        PulseWidgetsLiveActivity()
    }
}
