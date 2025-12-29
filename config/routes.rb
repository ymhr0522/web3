Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"

  #~hello/indexでアクセスされたらhelloコントローラーのindexアクションを実行
  get 'hello/index'=>'hello#index'
  get 'hello/link'=>'hello#link'

  #リンクはtweets、表示はindexアクション
  get 'tweets'=>'tweets#index'

  get'tweets/new' => 'tweets#new'

  #ユーザーから情報を送信する時に。DBに変更が加わる
  post 'tweets' => 'tweets#create'

  #idの部分に入った文字をあくしょん(@tweet = Tweet.find(params[:id]))の中でparams[:id]と入力することで受け取れる
  get 'tweets/:id' => 'tweets#show',as: 'tweet'

  patch 'tweets/:id' => 'tweets#update'
  delete 'tweets/:id' => 'tweets#destroy'
  get 'tweets/:id/edit' => 'tweets#edit', as:'edit_tweet'

  root 'hello#index'

end
