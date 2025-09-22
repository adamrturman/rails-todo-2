# Defines all the URL routes that the application will respond to
Rails.application.routes.draw do
  # This sets the homepage - when someone visits use the controller's index action
  root 'todos#index'

  # resources is a Rails helper that creates multiple related routes at once
  # we specify to create these 3 RESTful routes for the todos controller
  resources :todos, only: [:index, :create, :destroy]

  # GET    /todos          -> todos#index   (list all todos)
  # POST   /todos          -> todos#create  (process form submission)
  # DELETE /todos/:id      -> todos#destroy (delete a specific todo by its ID)
end
