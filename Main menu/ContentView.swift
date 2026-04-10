//
//  ContentView.swift
//  Main menu
//
//  Created by Алексей Макаров on 09.04.2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var index = 0
    @State private var show = false
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                
                HStack {
                    VStack(alignment: .leading, spacing: 12) {
                        Image("avatar")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 70, height: 70)
                            .clipShape(Circle())
                        
                        Text("Привет,")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.top, 10)
                        
                        Text("Leshadg")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        menuButton(
                            icon: "star",
                            title: "Избранное",
                            selectedIndex: 2
                        )
                        
                        menuButton(
                            icon: "book.pages",
                            title: "Каталог",
                            selectedIndex: 0
                        )
                        
                        
                        menuButton(
                            icon: "basket",
                            title: "Мои заказы",
                            selectedIndex: 3
                        )
                        
                        menuButton(
                            icon: "trash",
                            title: "Корзина",
                            selectedIndex: 1
                        )
                    
                        Divider()
                            .frame(width: 210)
                            .background(Color.white)
                            .padding(.vertical, 30)
                        
                        
                        Button(action: {
                        }) {
                            HStack(spacing: 15) {
                                Image(systemName: "rectangle.portrait.and.arrow.forward")
                                    .foregroundColor(.white)
                                
                                Text("Выход")
                                    .foregroundColor(.white)
                            }
                            .padding(.vertical, 10)
                            .padding(.horizontal)
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 70)
                    .padding(.horizontal, 20)
                    
                    Spacer()
                }
                
                VStack(spacing: 0) {
                    HStack(spacing: 15) {
                        Button(action: {
                            withAnimation(.easeInOut) {
                                show.toggle()
                            }
                        }) {
                            Image(systemName: show ? "xmark" : "line.horizontal.3")
                                .resizable()
                                .frame(width: show ? 18 : 22, height: 18)
                                .foregroundColor(Color.black.opacity(0.7))
                        }
                        
                        Text(titleForIndex())
                            .font(.title)
                            .foregroundColor(Color.black.opacity(0.7))
                        
                        Spacer()
                    }
                    .padding(.top, 70)
                    .padding(.horizontal, 20)
                    
                    GeometryReader { _ in
                        VStack {
                            switch index {
                            case 0: Catalogue()
                            case 1: Cart()
                            case 2: Fav()
                            case 3: Orders()
                            default: Catalogue()
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                }
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: show ? 30 : 0, style: .continuous))
                .scaleEffect(x: show ? 0.9 : 1, anchor: .leading)
                .offset(x: show ? geo.size.width * 0.6 : 0)
                .rotationEffect(.degrees(show ? 0 : 0), anchor: .topLeading)
                .gesture(
                    DragGesture()
                        .onEnded { value in
                            if value.translation.width < -50 && show {
                                withAnimation(.easeInOut) {
                                    show = false
                                }
                            }
                            if value.translation.width > 50 && !show {
                                withAnimation(.easeInOut) {
                                    show = true
                                }
                            }
                        }
                )
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .background(Color.black)
        }
        .ignoresSafeArea()
    }

    @ViewBuilder
    func menuButton(icon: String, title: String, selectedIndex: Int) -> some View {
        Button(action: {
            index = selectedIndex
            withAnimation(.easeInOut) {
                show.toggle()
            }
        }) {
            HStack(spacing: 25) {
                Image(systemName: icon)
                    .foregroundColor(index == selectedIndex ? .black : .white)
                
                Text(title)
                    .foregroundColor(index == selectedIndex ? .black : .white)
                    .lineLimit(1)
//                    .minimumScaleFactor(0.7)
                
                Spacer()
            }
            .padding(.vertical, 10)
            .padding(.horizontal)
            .background(index == selectedIndex ? Color.white : Color.clear)
            .cornerRadius(10)
            .frame(width: 210)
        }
    }
    
    func titleForIndex() -> String {
        switch index {
        case 0: return "Каталог"
        case 1: return "Корзина"
        case 2: return "Избранное"
        case 3: return "Мои заказы"
        default: return "Каталог"
        }
    }
}

struct Catalogue: View {
    var body: some View {
        VStack {
            Text("Каталог")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct Cart: View {
    var body: some View {
        VStack {
            Text("Корзина")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct Orders: View {
    var body: some View {
        VStack {
            Text("Мои заказы")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct Fav: View {
    var body: some View {
        VStack {
            Text("Избранное")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ContentView()
}
