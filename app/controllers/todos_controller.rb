class TodosController < ApplicationController
  def index
    # On the home page, show both all the todos from the database
    @todos = Todo.all

    # And create an empty todo for the input so the user can create a new todo
    @todo = Todo.new

    # This route will have access to both instances variables
  end

  def create
    # Creates a new Todo with the filtered form data
    @todo = Todo.new(todo_params)
    
    # Try to save the new todo to the database
    if @todo.save
      # If successful, redirect back to the index page (which will show the updated list)
      # This prevents duplicate submissions if user refreshes the page
      redirect_to todos_path
    else
      # If save failed (validation errors), we need to show the form again
      # But since our form is on the index page, we need to reload @todos for the list
      @todos = Todo.all
      # render :index shows the index template with both @todos and @todo (which has errors)
      render :index
    end
  end

  def destroy
    # Find the specific entry to delete by its parameter 'id'
    @todo = Todo.find(params[:id])

    @todo.destroy

    redirect_to todos_path
  end

  # Strong parameters method - filters form data for security
  # Only allows the 'title' field, prevents malicious form submissions
  private def todo_params
    # 'params' is a special method available in all Rails controllers
    # provided automatically by ActionController
    params.require(:todo).permit(:title)
  end
end
