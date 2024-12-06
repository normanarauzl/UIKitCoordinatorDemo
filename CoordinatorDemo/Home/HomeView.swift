//
//  HomeView.swift
//  CoordinatorDemo
//
//  Created by Norman Arauz on 31/10/24.
//

import SwiftUI

struct HomeView<R: HomeRouter>: View {

    private let router: R

    init(router: R) {
        self.router = router
    }

    var body: some View {
        VStack {
            Text("Home View")

            Button {
                router.process(route: .showInformation)
            } label: {
                Text("Go to information view")
            }
        }
    }
}
