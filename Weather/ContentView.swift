//
//  ContentView.swift
//  Weather
//
//  Created by rojin on 3.04.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var isDark = false
    @StateObject private var viewModel = WeatherViewModel()
    var weatherList : [WeatherModel]
    @State private var weather: WeatherModel
    @State private var curretnIndex: Int = 0

    init(isDark: Bool = false, weatherList: [WeatherModel]) {
        self.isDark      = isDark
        self.weatherList = weatherList
        _weather         = State(initialValue: weatherList[0])
    }

    var body: some View {
        ZStack(alignment: .topTrailing){
            BackgroundView(isDark: isDark)
            VStack{
                TextView(title:viewModel.weather?.name ?? "" ,size: 40).padding()
                AsyncImage(url: viewModel.weather?.weather.first?.iconURL)
                    .frame( width: 180, height: 180)
                TextView(title:viewModel.weather?.weather.first?.description ?? "",size: 32)
                Spacer()
//                MainWeatherView(image:weather.image, temp:weather.temp)
                ScrollView(.horizontal,showsIndicators: false,){
                    LazyHStack(spacing: 8){
                        ForEach(weatherList) { weather in
                            WeatherSubView(day: weather.day, image:weather.image, temp: weather.temp)
                        }
                    }

                }.fixedSize(horizontal: false, vertical: true)

                Spacer()
                ButtonView(title:"Change Day Time",action: {
                    if curretnIndex == (weatherList.count)-1 {
                        curretnIndex = 0
                    }
                    else {
                        curretnIndex  = curretnIndex + 1
                    }
                    weather = weatherList[curretnIndex]
                })
                Spacer()

            }
            Button(action: {
                isDark.toggle()
            }) {
                Image(systemName: "plus")
                    .padding(8).foregroundColor(isDark ? .black: .accentColor)
            }
            .buttonStyle(.borderedProminent)
            .tint(.white)
            .clipShape(Circle())

        }.task {
            await viewModel.fetchWeather()
        }
    }
}

#Preview {
    ContentView(weatherList:WeatherModelList.weatherList )
}

struct BackgroundView: View{
    var isDark : Bool
    var body : some View{

        //        LinearGradient(gradient: Gradient(colors:[ .blue,.gray]),
        //                       startPoint: .topLeading,
        //                       endPoint: .bottomTrailing)
        //                       .ignoresSafeArea()

        ContainerRelativeShape()
            .fill(isDark ? Color.black.gradient : Color.blue.gradient)
            .ignoresSafeArea()

    }
}
struct MainWeatherView :View {
    var image :String
    var temp  :Int

    var body :some View {
        VStack (spacing: 4){
            ImageView(image: image, width: 180, height: 180)
            TextView(title:"\(temp)°C",size: 70)

        }
    }
}

struct WeatherSubView: View{
    var day   : String
    var image :String
    var temp  :Int
    var body: some View {
        VStack (alignment: .leading){
            TextView(title:day,size: 20)
            ImageView(image: image, width: 48, height: 48)
            TextView(title:"\(temp)°C",weight: .bold)
        }.padding(.leading,16)
    }
}





