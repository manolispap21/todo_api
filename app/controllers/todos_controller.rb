class TodosController < ApplicationController

  def index
    todos = current_user.todos.includes(:items)
    render json: todos.as_json(include: :items), status: :ok
  end

  def show
    todo = current_user.todos.find_by(id: params[:id])
    return render_not_found unless todo

    render json: todo, status: :ok
  end

  def create
    todo = current_user.todos.build(todo_params)

    if todo.save
      render json: todo, status: :created
    else
      render json: { errors: todo.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    todo = current_user.todos.find_by(id: params[:id])
    return render_not_found unless todo

    if todo.update(todo_params)
      render json: todo, status: :ok
    else
      render json: { errors: todo.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    todo = current_user.todos.find_by(id: params[:id])
    return render_not_found unless todo

    todo.destroy
    head :no_content
  end

  private

  def todo_params
    params.permit(:title)
  end

  def render_not_found
    render json: { error: "Not Found" }, status: :not_found
  end
end
